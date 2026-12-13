module Metal
  @[AlwaysInline]
  def self.keep_alive(value) : Nil
    asm("" :: "r"(pointerof(value)) : "memory" : "volatile")
  end

  # Typed Objective-C dispatch leaves every selector available, including API
  # additions not yet given a named convenience method here. Callers supply the
  # exact C ABI argument/return types. No window, shader or submission policy.
  SEND = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "objc_msgSend")

  def self.autoreleasepool(&)
    pool = LibMetal.autorelease_pool_push
    begin
      yield
    ensure
      LibMetal.autorelease_pool_pop(pool)
    end
  end

  class Object
    # Encoders keep their recording owner reachable while being used from Crystal.
    # Native associations keep indirect/otherwise-unretained resources alive even
    # after the command's Crystal wrapper is collected following submission.
    property recording_owner : Object?

    # :nodoc:
    @retained_handles : Set(UInt64)? = nil

    # :nodoc:
    def retain_native(resource : Object?)
      return unless resource
      target = resource.to_unsafe
      return if target == handle
      owner = to_unsafe
      # Invert the address so the conservative GC does not keep native
      # resources alive by treating a cache key as a pointer.
      retained = @retained_handles ||= Set(UInt64).new
      return unless retained.add?(~target.address)
      LibMetal.set_associated_object(owner, target, target, 1_u64)
    ensure
      Metal.keep_alive({self, resource})
    end

    # :nodoc:
    def retain_encoded(resource : Object?)
      recording_owner.try(&.retain_native(resource))
    end

    getter handle : Void*

    @owned : Bool
    @closed = false

    def initialize(@handle, @owned = false)
      raise "Metal returned a nil object" if handle.null?
    end

    def inspect(io : IO) : Nil
      io << "#<" << self.class.name << " handle=0x" << handle.address.to_s(16) << " closed=" << closed? << '>'
    end

    def closed? : Bool
      @closed
    end

    def close
      return if @closed
      @retained_handles.try(&.clear)
      @retained_handles = nil
      @recording_owner = nil
      LibMetal.release(handle) if @owned
      @closed = true
    end

    def finalize
      close
    end

    def to_unsafe : Void*
      raise "Metal object is closed" if closed?
      handle
    end

    # Native structure return conventions differ on Intel and Apple Silicon.
    def send(selector : String, result : T.class, *args : *A) forall T, A
      {% if flag?(:x86_64) %}
        if sizeof(T) > 16
          entry = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "objc_msgSend_stret")
          raise "objc_msgSend_stret is unavailable" if entry.null?
          value = uninitialized T
          Proc(Pointer(T), Void*, Void*, *A, Nil).new(entry, Pointer(Void).null).call(pointerof(value), to_unsafe, LibMetal.selector(selector), *args)
          return value
        end
      {% end %}
      raise "objc_msgSend is unavailable" if SEND.null?
      {% if T == Void %}
        Proc(Void*, Void*, *A, Nil).new(SEND, Pointer(Void).null).call(to_unsafe, LibMetal.selector(selector), *args)
      {% else %}
        Proc(Void*, Void*, *A, T).new(SEND, Pointer(Void).null).call(to_unsafe, LibMetal.selector(selector), *args)
      {% end %}
    end

    def self.alloc_init(name : String) : Void*
      klass = Object.new(LibMetal.get_class(name))
      allocated = Object.new(klass.send("alloc", Pointer(Void)))
      allocated.send("init", Pointer(Void))
    end
  end

  class Object
    def self.from_native(pointer : Void*, owned : Bool = false) : self?
      return nil if pointer.null?
      new(owned ? pointer : LibMetal.retain(pointer), owned: true)
    end

    def self.native_handle(value : Object) : Void*
      value.to_unsafe
    end

    def self.native_handle(value : String) : Void*
      string_handle(value)
    end

    def self.string_handle(value : String?) : Void*
      return Pointer(Void).null unless value
      Object.new(LibMetal.get_class("NSString")).send("stringWithUTF8String:", Pointer(Void), value.to_unsafe)
    end

    def self.read_string(pointer : Void*) : String?
      return nil if pointer.null?
      String.new(Object.new(pointer).send("UTF8String", Pointer(UInt8)))
    end
  end

  class NativeString < Object
    def self.from_string(value : String) : self
      from_native(Object.string_handle(value)).not_nil!
    end

    def to_s(io : IO)
      io << Object.read_string(to_unsafe)
    end
  end

  class NativeError < Object
    def localized_description : String
      Object.read_string(send("localizedDescription", Pointer(Void))).not_nil!
    end
  end

  class Error < Exception
    def initialize(error : Void*)
      super(error.null? ? "Metal operation failed" : NativeError.new(error).localized_description)
    end
  end

  {% for name in %w(NativeData URL Bundle Number DispatchQueue DispatchData IOSurface) %}
    class {{name.id}} < Object
    end
  {% end %}

  class NativeArray(T) < Object
    def self.from_array(values : Array(T)) : self
      pointers = values.map { |value| Object.native_handle(value) }
      pointer = Object.new(LibMetal.get_class("NSArray")).send("arrayWithObjects:count:", Pointer(Void), pointers.to_unsafe, values.size.to_u64)
      from_native(pointer).not_nil!
    end

    def size : UInt64
      send("count", UInt64)
    end

    def [](index : UInt64) : T
      pointer = send("objectAtIndex:", Pointer(Void), index)
      {% if T == String %}
        Object.read_string(pointer).not_nil!
      {% else %}
        T.from_native(pointer).not_nil!
      {% end %}
    end
  end

  class NativeDictionary(K, V) < Object
    def self.from_hash(values : Hash(K, V)) : self
      keys = values.keys.map { |key| Object.native_handle(key) }
      objects = values.values.map { |value| Object.native_handle(value) }
      pointer = Object.new(LibMetal.get_class("NSDictionary")).send("dictionaryWithObjects:forKeys:count:", Pointer(Void), objects.to_unsafe, keys.to_unsafe, values.size.to_u64)
      from_native(pointer).not_nil!
    end

    def [](key : K) : V?
      pointer = send("objectForKey:", Pointer(Void), Object.native_handle(key))
      {% if V == String %}
        Object.read_string(pointer)
      {% else %}
        V.from_native(pointer)
      {% end %}
    end
  end

  # Typed native object pointer storage for arrays and out parameters. The
  # caller retains the allocation and the objects while native code uses it.
  struct ObjectPointer(T)
    getter pointer : Pointer(Pointer(Void))

    def initialize(@pointer)
    end

    def self.null : self
      new(Pointer(Pointer(Void)).null)
    end

    def to_unsafe : Pointer(Pointer(Void))
      pointer
    end

    def [](index : Int) : T?
      T.from_native(pointer[index])
    end
  end

  # Objective-C block pointers have a different ABI from Crystal/C Proc values.
  # Adopt/copy a native block, preserving its native capture and disposal rules.
  class NativeBlock < Object
    protected def invoke_address : Void*
      to_unsafe.as(LibMetal::BlockLiteral*).value.invoke
    end

    def self.from_native(pointer : Void*, owned : Bool = false) : self?
      return nil if pointer.null?
      new(owned ? pointer : LibMetal.block_copy(pointer), owned: true)
    end

    def close
      return if closed?
      LibMetal.block_release(handle) if @owned
      @closed = true
    end
  end
end
