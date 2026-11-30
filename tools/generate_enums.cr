# Generate Metal enums from the installed SDK's Clang Objective-C JSON AST.
require "./support"
include GeneratorSupport

nodes = JSON.parse(File.read(ARGV[0]? || abort("Usage: crystal run tools/generate_enums.cr -- AST.json")))["inner"].as_a
output = ["# Generated from Apple Metal SDK headers. Availability remains device/OS-specific.", "module Metal"]

def constant_value(node : Node) : String?
  return node["value"].as_s if str(node, "kind") == "ConstantExpr" && node["value"]?
  children(node).each do |child|
    if value = constant_value(child)
      return value
    end
  end
  nil
end

nodes.each do |node|
  name = str(node, "name")
  next unless str(node, "kind") == "EnumDecl" && name.starts_with?("MTL")
  items = children(node).select { |n| str(n, "kind") == "EnumConstantDecl" }
  next if items.empty?
  underlying = node["fixedUnderlyingType"]?.try { |n| str(n, "desugaredQualType", "unsigned long") } || "unsigned long"
  unsigned = underlying.includes?("unsigned")
  bits = underlying.includes?("char") ? 8 : underlying.ends_with?("int") ? 32 : 64
  scalar = "#{unsigned ? "UInt" : "Int"}#{bits}"
  suffix = "#{unsigned ? "u" : "i"}#{bits}"
  short = name[3..]
  short = "Metal" + short unless short[0].letter?
  prefix = name == "MTLResourceOptions" ? "MTLResource" : name
  flags = children(node).any? { |n| str(n, "kind") == "FlagEnumAttr" }
  output << "  enum #{short} : #{scalar}"
  last = -1_i128
  items.each do |item|
    value = constant_value(item)
    last = value ? value.to_i128 : last + 1
    label = str(item, "name").lchop(prefix)
    label = label.lchop("MTL") if label == str(item, "name")
    label = "Type" + label if label.empty? || !label[0].letter?
    output << "    #{label} = #{last}_#{suffix}"
  end
  if flags
    output.concat(["    def |(other : self) : self", "      self.class.new(value | other.value)", "    end", "    def &(other : self) : self", "      self.class.new(value & other.value)", "    end"])
  end
  output << "  end"
end
output << "end\n"
File.write(Path[__DIR__].parent / "src/metal/enums.cr", output.join("\n"))
