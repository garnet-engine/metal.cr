# Compare Metal native record layouts with the installed Apple SDK.
require "./support"
require "file_utils"
include GeneratorSupport

base = Path[__DIR__].parent
records = JSON.parse(File.read(base / "tools/coverage.json"))["records"].as_a.map(&.as_s)
temp = Path[File.tempname("metal-abi-", nil)]
Dir.mkdir(temp)
begin
  c = ["#import <Metal/Metal.h>", "#include <stdio.h>", "#include <stddef.h>", "int main(void) {"]
  crystal = ["require \"lib_metal\""]
  records.each do |name|
    short = name[3..]
    short = "Metal" + short if short[0].number?
    c << "printf(\"#{name} %zu %zu\\n\", sizeof(#{name}), _Alignof(#{name}));"
    crystal << "puts \"#{name} \#{sizeof(LibMetal::#{short})} \#{alignof(LibMetal::#{short})}\""
  end
  c << "return 0; }"
  File.write(temp / "probe.m", c.join("\n"))
  File.write(temp / "probe.cr", crystal.join("\n"))
  run("xcrun", ["clang", "-x", "objective-c", (temp / "probe.m").to_s, "-o", (temp / "native").to_s])
  env = {"CRYSTAL_CACHE_DIR" => ENV["CRYSTAL_CACHE_DIR"]? || (temp / "cache").to_s,
         "CRYSTAL_PATH"      => capture("crystal", ["env", "CRYSTAL_PATH"]).strip + ":" + (base / "src").to_s}
  expected = capture((temp / "native").to_s, [] of String)
  actual = capture("crystal", ["run", (temp / "probe.cr").to_s], env)
  unless expected == actual
    STDERR.puts "Metal ABI mismatch. SDK:\n#{expected}\nCrystal:\n#{actual}"
    exit 1
  end
  puts "#{records.size} Metal record sizes and alignments match the SDK"
ensure
  FileUtils.rm_rf(temp)
end
