module Metal
  class Device
    def self.default : Device
      new(LibMetal.create_system_default_device, owned: true)
    end

    def new_buffer(length : UInt64, options : ResourceOptions = ResourceOptions::StorageModeShared) : Buffer
      new_buffer_with_length_options(length, options).not_nil!
    end

    def new_texture(descriptor : TextureDescriptor) : Texture
      new_texture_with_descriptor(descriptor).not_nil!
    end

    def new_library(source : String) : Library
      error = Pointer(Void).null
      value = new_library_with_source_options_error(source, nil, ObjectPointer(NativeError).new(pointerof(error)))
      raise Error.new(error) unless value
      value
    end

    def new_compute_pipeline(function : Function) : ComputePipelineState
      error = Pointer(Void).null
      value = new_compute_pipeline_state_with_function_error(function, ObjectPointer(NativeError).new(pointerof(error)))
      raise Error.new(error) unless value
      value
    end
  end

  class Library
    def new_function(name : String) : Function
      new_function_with_name(name).not_nil!
    end
  end

  class CommandBuffer
    def compute_encoder : ComputeCommandEncoder
      compute_command_encoder.not_nil!
    end

    def blit_encoder : BlitCommandEncoder
      blit_command_encoder.not_nil!
    end
  end

  class ComputeCommandEncoder
    def pipeline=(pipeline : ComputePipelineState)
      set_compute_pipeline_state(pipeline)
    end

    def buffer(buffer : Buffer, offset : UInt64, index : UInt64)
      set_buffer_offset_at_index(buffer, offset, index)
    end

    def dispatch_threadgroups(groups : Size, threads_per_group : Size)
      dispatch_threadgroups_threads_per_threadgroup(groups, threads_per_group)
    end
  end
end

module Metal
  class Device
    def self.all : NativeArray(Device)
      NativeArray(Device).from_native(LibMetal.copy_all_devices, owned: true).not_nil!
    end

    def self.all(observer : ObjectPointer(Object), handler : DeviceNotificationHandler) : NativeArray(Device)
      NativeArray(Device).from_native(LibMetal.copy_all_devices_with_observer(observer.to_unsafe, handler.to_unsafe), owned: true).not_nil!
    end
  end

  class Object
    def remove_device_observer
      LibMetal.remove_device_observer(to_unsafe)
    end

    def responds_to_selector?(selector : String) : Bool
      send("respondsToSelector:", Bool, LibMetal.selector(selector))
    end
  end

  # This C API owns a compression stream, not an Objective-C object.
  class CompressionContext
    getter handle : Void*
    @closed = false

    def self.default_chunk_size : LibC::SizeT
      LibMetal.io_compression_context_default_chunk_size
    end

    def initialize(path : String, method : IOCompressionMethod, chunk_size = self.class.default_chunk_size)
      @handle = LibMetal.io_create_compression_context(path, method.value, chunk_size)
      raise "Metal could not create the compression context" if @handle.null?
    end

    def append(data : Bytes)
      raise "Compression context is closed" if @closed
      LibMetal.io_compression_context_append_data(handle, data.to_unsafe, data.size.to_u64)
    end

    def flush_and_destroy : IOCompressionStatus
      raise "Compression context is closed" if @closed
      @closed = true
      IOCompressionStatus.new(LibMetal.io_flush_and_destroy_compression_context(handle))
    end
  end
end

module Metal
  class Buffer
    def write(bytes : Bytes, offset : Int = 0)
      raise IndexError.new if offset < 0 || offset.to_u64 + bytes.size.to_u64 > length
      pointer = contents
      raise "Buffer is not CPU accessible" if pointer.null?
      Slice.new(pointer.as(UInt8*) + offset, bytes.size).copy_from(bytes)
    ensure
      Metal.keep_alive({self, bytes})
    end

    def read(size : Int, offset : Int = 0) : Bytes
      raise IndexError.new if size < 0 || offset < 0 || offset.to_u64 + size.to_u64 > length
      pointer = contents
      raise "Buffer is not CPU accessible" if pointer.null?
      Slice.new(pointer.as(UInt8*) + offset, size).dup
    ensure
      Metal.keep_alive(self)
    end
  end

  class Device
    def new_render_pipeline(descriptor : RenderPipelineDescriptor) : RenderPipelineState
      error = Pointer(Void).null
      value = new_render_pipeline_state_with_descriptor_error(descriptor, ObjectPointer(NativeError).new(pointerof(error)))
      raise Error.new(error) unless value
      value
    end
  end

  class RenderCommandEncoder
    def vertex_bytes(bytes : Bytes, index : UInt64)
      set_vertex_bytes_length_at_index(bytes.to_unsafe.as(Void*), bytes.size.to_u64, index)
    ensure
      Metal.keep_alive(bytes)
    end

    def fragment_bytes(bytes : Bytes, index : UInt64)
      set_fragment_bytes_length_at_index(bytes.to_unsafe.as(Void*), bytes.size.to_u64, index)
    ensure
      Metal.keep_alive(bytes)
    end
  end
end
