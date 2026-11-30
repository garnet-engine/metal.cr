# Generate named Metal interfaces from an Apple SDK Clang JSON AST.
require "./support"

class MetalAPIGenerator
  include GeneratorSupport

  class MappingError < Exception
  end

  alias Mapping = Tuple(String, String)
  alias BlockSignature = Tuple(String, String, String, Array(Mapping))
  @base = Path[__DIR__].parent
  @nodes : Array(Node)
  @by_id = {} of String => Node
  @typedefs = {} of String => Node
  @enums = {} of String => Node
  @classes = {} of String => Node
  @records = {} of String => Node
  @blocks = {} of String => BlockSignature
  PRIMITIVE = {"void" => "Void", "BOOL" => "Bool", "bool" => "Bool", "NSUInteger" => "UInt64", "NSInteger" => "Int64", "uint64_t" => "UInt64", "uint32_t" => "UInt32", "uint16_t" => "UInt16", "uint8_t" => "UInt8", "int32_t" => "Int32", "unsigned long" => "UInt64", "long" => "Int64", "unsigned int" => "UInt32", "int" => "Int32", "unsigned short" => "UInt16", "unsigned char" => "UInt8", "char" => "Int8", "float" => "Float32", "double" => "Float64", "size_t" => "LibC::SizeT", "kern_return_t" => "Int32", "task_id_token_t" => "UInt32", "NSRange" => "LibMetal::Range", "CFTimeInterval" => "Float64", "NSTimeInterval" => "Float64"}
  FOREIGN   = {"NSString" => "String", "NSError" => "NativeError", "NSData" => "NativeData", "NSURL" => "URL", "NSBundle" => "Bundle", "NSNumber" => "Number", "NSObject" => "Object"}

  def initialize(path : String)
    @nodes = JSON.parse(File.read(path))["inner"].as_a
    @nodes.each { |node| index(node) }
    @nodes.each do |node|
      name = str(node, "name")
      kind = str(node, "kind")
      @typedefs[name] = node if kind == "TypedefDecl"
      if kind == "EnumDecl" && name.starts_with?("MTL") && children(node).any? { |n| str(n, "kind") == "EnumConstantDecl" }
        @enums[name] = node
      end
      if name.starts_with?("MTL") && %w(ObjCProtocolDecl ObjCInterfaceDecl).includes?(kind)
        if children(node).size > (@classes[name]?.try { |n| children(n).size } || 0)
          @classes[name] = node
        end
      end
    end
    @nodes.each do |node|
      if str(node, "kind") == "ObjCCategoryDecl"
        owner = node["interface"]?.try { |n| str(n, "name") }
        if owner && (definition = @classes[owner]?)
          definition["inner"].as_a.concat(children(node))
        end
      end
    end
    @typedefs.each do |name, node|
      qualified = node["type"]["qualType"].as_s
      if name.starts_with?("MTL") && (qualified.starts_with?("struct ") || qualified.starts_with?("union "))
        if id = record_id(node)
          @records[name] = @by_id[id]
        end
      end
    end
  end

  def index(node : Node)
    if id = node["id"]?.try(&.as_s)
      old = @by_id[id]?
      @by_id[id] = node if !old || children(node).size > children(old).size
    end
    children(node).each { |child| index(child) }
  end

  def record_id(node : Node) : String?
    if tag = node["ownedTagDecl"]?
      return str(tag, "id") if str(tag, "kind") == "RecordDecl"
    end
    children(node).each do |child|
      if id = record_id(child)
        return id
      end
    end
    nil
  end

  def short(name : String) : String
    name = name.lchop("MTL")
    name[0].number? ? "Metal" + name : name
  end

  def safe(name : String) : String
    %w(in out end begin type class module alias self select next).includes?(name) ? name + "_" : name
  end

  def clean(type : String) : String
    type.gsub(/\b(const|volatile|_Nonnull|_Nullable|_Nullable_result|_Null_unspecified|__strong|__weak|__autoreleasing|__unsafe_unretained|API_AVAILABLE)\b/, "").gsub(/\s+/, " ").strip
  end

  def split(type : String) : Array(String)
    depth = 0
    parts = [] of String
    start = 0
    type.each_char_with_index do |char, index|
      depth += 1 if "<([".includes?(char)
      depth -= 1 if ">)]".includes?(char)
      if char == ',' && depth == 0
        parts << type[start...index].strip
        start = index + 1
      end
    end
    parts << type[start..].strip
  end

  def mapping(type : String, owner = "Object") : Mapping
    type = clean(type)
    if primitive = PRIMITIVE[type]?
      return {primitive, "scalar"}
    end
    return {short(type), "enum"} if @enums.has_key?(type)
    return {"LibMetal::" + short(type), "scalar"} if @records.has_key?(type)
    return {short(owner), "object"} if type == "instancetype"
    return {"Object", "object"} if %w(id Class).includes?(type)
    if foreign = {"dispatch_queue_t" => "DispatchQueue", "dispatch_data_t" => "DispatchData", "IOSurfaceRef" => "IOSurface"}[type]?
      return {foreign, "object"}
    end
    if match = type.match(/\Aid<(.+)>\s*(\*)*\z/)
      name = short(split(match[1])[0])
      return match[2]? ? {"ObjectPointer(#{name})", "object_pointer"} : {name, "object"}
    end
    if match = type.match(/\A(NSArray|NSDictionary)<(.+)>\s*\*(\s*\*)?\z/)
      types = split(match[2]).map { |arg| mapping(arg, owner)[0] }
      name = (match[1] == "NSArray" ? "NativeArray" : "NativeDictionary") + "(#{types.join(", ")})"
      return match[3]? ? {"ObjectPointer(#{name})", "object_pointer"} : {name, "object"}
    end
    if match = type.match(/\A(MTL\w+|NS\w+)\s*\*(\s*\*)?\z/)
      objc_type = match[1]
      if @classes.has_key?(objc_type) || FOREIGN.has_key?(objc_type) || %w(NSArray NSDictionary).includes?(objc_type)
        name = @classes.has_key?(objc_type) ? short(objc_type) : FOREIGN[objc_type]? || {"NSArray" => "NativeArray(Object)", "NSDictionary" => "NativeDictionary(Object, Object)"}[objc_type]
        return {"ObjectPointer(#{name == "String" ? "NativeString" : name})", "object_pointer"} if match[2]?
        return {name, name == "String" ? "string" : "object"}
      end
    end
    if type.includes?('^')
      match = type.match(/\A(.+)\(\^\s*\)\((.*)\)\z/) || raise MappingError.new("block #{type}")
      parts = match[2] == "void" ? [] of String : split(match[2])
      result, kind = mapping(match[1], owner)
      args = parts.map { |arg| mapping(arg, owner) }
      @blocks[type] ||= {"Block#{@blocks.size}", result, kind, args}
      return {@blocks[type][0], "block"}
    end
    if match = type.match(/\A(.+)\[(\d+)\]\z/)
      return {"#{mapping(match[1], owner)[0]}[#{match[2]}]", "scalar"}
    end
    if type.ends_with?('*')
      name, kind = mapping(type.rchop('*').strip, owner)
      return {"Pointer(#{native(name, kind)})", "scalar"}
    end
    if typedef = @typedefs[type]?
      target = typedef["type"]["qualType"].as_s
      return mapping(target, owner) if target != type
    end
    raise MappingError.new("unmapped #{type}")
  end

  def native(type : String, kind : String) : String
    return "Pointer(Void)" if %w(object string block).includes?(kind)
    return "Pointer(Pointer(Void))" if kind == "object_pointer"
    if kind == "enum"
      node = @enums["MTL" + type.lchop("Metal")]
      underlying = node["fixedUnderlyingType"]?.try { |n| str(n, "desugaredQualType", "unsigned long") } || "unsigned long"
      bits = underlying.includes?("char") ? 8 : underlying.ends_with?("int") ? 32 : 64
      return "#{underlying.includes?("unsigned") ? "UInt" : "Int"}#{bits}"
    end
    type
  end

  def convert_arg(type : String, kind : String, name : String, nullable : Bool) : String
    return "Object.string_handle(#{name})" if kind == "string"
    if %w(object block object_pointer).includes?(kind)
      return nullable && kind != "object_pointer" ? "(#{name} ? #{name}.to_unsafe : Pointer(Void).null)" : "#{name}.to_unsafe"
    end
    kind == "enum" ? name + ".value" : name
  end

  def wrap_return(type : String, kind : String, expression : String, nullable : Bool, owned : Bool) : String
    return "#{type}.new(#{expression})" if kind == "enum"
    suffix = nullable ? "" : ".not_nil!"
    return "Object.read_string(#{expression})#{suffix}" if kind == "string"
    return "#{type}.from_native(#{expression}, owned: #{owned})#{suffix}" if %w(object block).includes?(kind)
    expression
  end

  def evaluate(node : Node) : Int128
    return node["value"].as_s.to_i128 if node["value"]?
    operands = children(node).reject { |n| str(n, "kind") == "AvailabilityAttr" }
    if str(node, "kind") == "BinaryOperator"
      a, b = operands.map { |n| evaluate(n) }
      case str(node, "opcode")
      when "+" then return a + b
      when "*" then return a * b
      end
    end
    return evaluate(operands[0]) if operands.size == 1
    raise "Unsupported constant expression: #{node}"
  end

  def generate
    record_lines = ["# Generated native Metal records.", "lib LibMetal", "  struct Range\n    location : UInt64\n    length : UInt64\n  end"]
    @records.each do |name, node|
      fields = children(node).select { |f| str(f, "kind") == "FieldDecl" }
      if name == "MTLPackedFloat3"
        fields = %w(x y z).map { |axis| JSON.parse({name: axis, type: {qualType: "float"}}.to_json) }
      end
      record_lines << "  struct #{short(name)}"
      fields.each do |field|
        raise "bitfield #{name}" if field["isBitfield"]?.try(&.as_bool)
        raise "anonymous field #{name}" if str(field, "name").empty?
        type, kind = mapping(field["type"]["qualType"].as_s)
        record_lines << "    #{snake(str(field, "name"))} : #{native(type, kind)}"
      end
      record_lines << "  end"
    end
    record_lines << "end"
    File.write(@base / "src/metal/records.cr", record_lines.join("\n") + "\n")
    lines = ["# Generated from the Metal SDK: named selectors on their declared types.", "module Metal"]
    coverage = [] of NamedTuple(type: String, selector: String, instance: Bool, method: String)
    @records.each_key { |name| lines << "  alias #{short(name)} = LibMetal::#{short(name)}" }
    @classes.each do |name, node|
      parent = node["super"]?.try { |n| str(n, "name") }
      unless parent && @classes.has_key?(parent)
        protocols = node["protocols"]?.try(&.as_a) || [] of Node
        parent = protocols.find { |p| @classes.has_key?(str(p, "name")) }.try { |p| str(p, "name") }
      end
      lines << "  class #{short(name)} < #{parent ? short(parent) : "Object"}"
      lines << "    def initialize(handle : Void*, owned : Bool = false)\n      super(handle, owned)\n    end"
      if str(node, "kind") == "ObjCInterfaceDecl"
        lines << "    def initialize\n      super(Object.alloc_init(\"#{name}\"), owned: true)\n    end"
      end
      properties = {} of String => String
      children(node).each do |property|
        next unless str(property, "kind") == "ObjCPropertyDecl"
        pname = str(property, "name")
        getter = property["getter"]?.try { |p| str(p, "name", pname) } || pname
        properties[getter] = snake(pname)
        unless property["readonly"]?.try(&.as_bool)
          default_setter = "set#{pname[0].upcase}#{pname[1..]}:"
          setter = property["setter"]?.try { |p| str(p, "name", default_setter) } || default_setter
          properties[setter] = snake(pname) + "="
        end
      end
      seen = Set(Tuple(String, Bool)).new
      children(node).each do |method_node|
        next unless str(method_node, "kind") == "ObjCMethodDecl"
        selector = str(method_node, "name")
        instance = method_node["instance"]?.try(&.as_bool) != false
        next if seen.includes?({selector, instance})
        seen << {selector, instance}
        method = properties[selector]? || selector.split(':').reject(&.empty?).map { |part| snake(part) }.join('_')
        method = "native_initialize" if method == "initialize"
        method = safe(method)
        args = [] of String
        calls = [] of String
        resource_args = [] of String
        resource_arrays = [] of String
        children(method_node).select { |p| str(p, "kind") == "ParmVarDecl" }.each_with_index do |param, index|
          qualified = param["type"]["qualType"].as_s
          type, kind = mapping(qualified, name)
          nullable = qualified.includes?("_Nullable") && %w(object string block).includes?(kind)
          arg = safe(snake(str(param, "name", "arg#{index}")))
          args << "#{arg} : #{type}#{nullable ? " | Nil" : ""}"
          resource_args << arg if kind == "object"
          resource_arrays << arg if kind == "object_pointer"
          calls << convert_arg(type, kind, arg, nullable)
        end
        qualified = method_node["returnType"]["qualType"].as_s
        type, kind = mapping(qualified, name)
        nullable = qualified.includes?("_Nullable") && %w(object string block).includes?(kind)
        result = type + (nullable ? " | Nil" : "")
        receiver = instance ? "self" : "Object.new(LibMetal.get_class(\"#{name}\"))"
        call = "#{receiver}.send(\"#{selector}\", #{native(type, kind)}#{calls.empty? ? "" : ", " + calls.join(", ")})"
        owned = selector.matches?(/^(new|copy|mutableCopy|alloc|init)(?:[A-Z]|$)/)
        expression = wrap_return(type, kind, call, nullable, owned)
        prelude = ""
        if instance && name.includes?("CommandEncoder")
          prelude = resource_args.map { |arg| "      retain_encoded(#{arg})\n" }.join
        elsif instance && name == "MTLArgumentEncoder"
          if selector.starts_with?("setArgumentBuffer:")
            prelude = "      self.recording_owner = argument_buffer\n"
          else
            prelude = resource_args.map { |arg| "      retain_encoded(#{arg})\n" }.join
          end
        end
        if instance && (name.includes?("CommandEncoder") || name == "MTLArgumentEncoder")
          argument_names = args.map { |arg| arg.split(" : ")[0] }
          length = argument_names.includes?("count") ? "count" : argument_names.includes?("range") ? "range.length" : nil
          if length
            resource_arrays.each { |arg| prelude += "      #{length}.times { |index| retain_encoded(#{arg}[index]) }\n" }
          end
        end
        if kind == "object" && type.includes?("CommandEncoder") && %w(MTLCommandBuffer MTL4CommandBuffer).includes?(name)
          expression += ".tap { |encoder| encoder.try { |value| value.recording_owner = self } }"
        end
        lines << "    # #{instance ? "-" : "+"}[#{name} #{selector}]\n    def #{instance ? "" : "self."}#{method}(#{args.join(", ")}) : #{result == "Void" ? "Nil" : result}\n#{prelude}      #{expression}\n    ensure\n      Metal.keep_alive({#{instance ? "self" : "nil"}#{args.empty? ? "" : ", " + args.map { |arg| arg.split(" : ")[0] }.join(", ")}})\n    end"
        coverage << {type: name, selector: selector, instance: instance, method: method}
      end
      lines << "  end"
    end
    @typedefs.each do |name, node|
      next unless name.starts_with?("MTL") && !@records.has_key?(name) && !@enums.has_key?(name) && !@classes.has_key?(name)
      begin
        type, kind = mapping(node["type"]["qualType"].as_s)
        lines << "  alias #{short(name)} = #{type}" if short(name) != type
      rescue MappingError
        # Match the existing generator's treatment of unrelated SDK typedefs.
        next
      end
    end
    @blocks.each do |qualified, signature|
      name, result, kind, args = signature
      params = [] of String
      calls = [] of String
      types = [] of String
      args.each_with_index do |mapping, index|
        type, arg_kind = mapping
        arg = "arg#{index}"
        params << "#{arg} : #{type}"
        types << native(type, arg_kind)
        calls << convert_arg(type, arg_kind, arg, false)
      end
      expression = "entry.call(to_unsafe#{calls.empty? ? "" : ", " + calls.join(", ")})"
      expression = wrap_return(result, kind, expression, false, false)
      proc_type = "Proc(#{(["Pointer(Void)"] + types + [result == "Void" ? "Nil" : native(result, kind)]).join(", ")})"
      lines << "  class #{name} < NativeBlock\n    # #{qualified}\n    def call(#{params.join(", ")}) : #{result == "Void" ? "Nil" : result}\n      entry = #{proc_type}.new(invoke_address, Pointer(Void).null)\n      #{expression}\n    end\n  end"
    end
    @nodes.each do |node|
      symbol = str(node, "name")
      next unless str(node, "kind") == "VarDecl" && symbol.starts_with?("MTL")
      type, kind = mapping(node["type"]["qualType"].as_s)
      unless kind == "string"
        lines << "  #{short(symbol)} = #{evaluate(node)}_u64"
        next
      end
      lines << "  def self.#{snake(short(symbol))} : String\n    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), \"#{symbol}\")\n    raise \"#{symbol} is unavailable on this OS\" if address.null?\n    Object.read_string(address.as(Pointer(Void)*).value).not_nil!\n  end"
    end
    lines << "end"
    File.write(@base / "src/metal/generated.cr", lines.join("\n\n") + "\n")
    report = {types: @classes.size, methods: coverage, blocks: @blocks.transform_values { |v| v[0] }, records: @records.keys}
    File.write(@base / "tools/coverage.json", report.to_pretty_json(indent: "  ") + "\n")
    run("crystal", ["tool", "format", (@base / "src/metal/generated.cr").to_s, (@base / "src/metal/records.cr").to_s])
    puts "#{@classes.size} types, #{coverage.size} methods, #{@records.size} records, #{@blocks.size} block signatures"
  end
end

MetalAPIGenerator.new(ARGV[0]? || abort("Usage: crystal run tools/generate_api.cr -- AST.json")).generate
