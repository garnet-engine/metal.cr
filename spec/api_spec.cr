require "spec"
require "metal"
require "weak_ref"

@[Link(ldflags: "#{__DIR__}/fixtures/libmetal_spec_blocks.a")]
lib MetalSpecBlocks
  fun completed_block = metal_spec_completed_block : Void*
  fun completions = metal_spec_completions : Int32
  fun lifetime_object = metal_spec_lifetime_object : Void*
  fun destructions = metal_spec_destructions : Int32
end

@[NoInline]
def recorded_metal_copy(device : Metal::Device)
  source = device.new_buffer(4_u64)
  source.write(Bytes[123, 0, 0, 0])
  destination = device.new_buffer(4_u64)
  queue = device.new_command_queue.not_nil!
  command = queue.command_buffer_with_unretained_references.not_nil!
  encoder = command.blit_encoder
  encoder.copy_from_buffer_source_offset_to_buffer_destination_offset_size(source, 0_u64, destination, 0_u64, 4_u64)
  encoder.end_encoding
  {queue, command, destination, WeakRef.new(source)}
end

it "executes after recorded input wrappers have been garbage collected" do
  Metal.autoreleasepool do
    device = Metal::Device.default
    queue, command, destination, source = recorded_metal_copy(device)
    10.times { GC.collect }
    raise "Source wrapper remained reachable" unless source.value.nil?
    command.commit
    command.wait_until_completed
    destination.read(4).should eq(Bytes[123, 0, 0, 0])
    command.close
    destination.close
    queue.close
    device.close
  end
end

@[NoInline]
def abandon_metal_object
  Metal::Object.from_native(MetalSpecBlocks.lifetime_object, owned: true)
  nil
end

it "releases native ownership when the Crystal wrapper is collected" do
  before = MetalSpecBlocks.destructions
  abandon_metal_object
  10.times { GC.collect }
  MetalSpecBlocks.destructions.should eq(before + 1)
end

it "holds repeated resources once until the recording owner closes" do
  owner = Metal::Object.from_native(MetalSpecBlocks.lifetime_object, owned: true) || raise "missing owner"
  resource = Metal::Object.from_native(MetalSpecBlocks.lifetime_object, owned: true) || raise "missing resource"
  before = MetalSpecBlocks.destructions
  owner.retain_native(owner)
  3.times { owner.retain_native(resource) }
  resource.close
  MetalSpecBlocks.destructions.should eq(before)
  owner.close
  owner.close
  MetalSpecBlocks.destructions.should eq(before + 2)
end

it "releases an owned native reference exactly once when finalized" do
  Metal.autoreleasepool do
    object = Metal::TextureDescriptor.new
    observer = Metal::TextureDescriptor.from_native(object.to_unsafe).not_nil!
    before = observer.send("retainCount", UInt64)
    object.finalize
    observer.send("retainCount", UInt64).should eq(before - 1)
    object.close
    observer.send("retainCount", UInt64).should eq(before - 1)
    observer.close
  end
end

it "exposes arbitrary formats and a caller-defined compute pipeline without Garnet" do
  Metal.autoreleasepool do
    device = Metal::Device.default
    owned = [] of Metal::Object
    begin
      buffer = device.new_buffer(4_u64, Metal::ResourceOptions::StorageModeShared)
      owned << buffer
      descriptor = Metal::TextureDescriptor.new
      owned << descriptor
      descriptor.width = 7_u64
      descriptor.height = 5_u64
      descriptor.pixel_format = Metal::PixelFormat::R16Float
      texture = device.new_texture(descriptor)
      owned << texture
      texture.width.should eq(7)
      texture.height.should eq(5)
      descriptor.pixel_format.should eq(Metal::PixelFormat::R16Float)
      sampler_descriptor = Metal::SamplerDescriptor.new
      owned << sampler_descriptor
      sampler_descriptor.min_filter = Metal::SamplerMinMagFilter::Linear
      sampler_descriptor.min_filter.should eq(Metal::SamplerMinMagFilter::Linear)
      sampler = device.new_sampler_state_with_descriptor(sampler_descriptor).not_nil!
      owned << sampler
      resource_device = texture.device
      owned << resource_device
      resource_device.registry_id.should eq(device.registry_id)
      pass = Metal::RenderPassDescriptor.new
      owned << pass
      attachments = pass.color_attachments
      owned << attachments
      attachment = attachments.object_at_indexed_subscript(0_u64)
      owned << attachment
      attachment.clear_color = Metal::ClearColor.new(red: 0.25, green: 0.5, blue: 0.75, alpha: 1.0)
      attachment.clear_color.green.should eq(0.5)
      source = "#include <metal_stdlib>\nusing namespace metal;\nkernel void fill(device uint* out [[buffer(0)]]) { out[0] = 42; }"
      library = device.new_library(source)
      owned << library
      function = library.new_function("fill")
      owned << function
      pipeline = device.new_compute_pipeline(function)
      owned << pipeline
      queue = device.new_command_queue.not_nil!
      owned << queue
      command = queue.command_buffer.not_nil!
      owned << command
      encoder = command.compute_encoder
      encoder.pipeline = pipeline
      encoder.buffer(buffer, 0_u64, 0_u64)
      size = Metal::Size.new(width: 1, height: 1, depth: 1)
      encoder.dispatch_threadgroups(size, size)
      encoder.end_encoding
      callback = Metal::CommandBufferHandler.from_native(MetalSpecBlocks.completed_block, owned: true).not_nil!
      command.add_completed_handler(callback)
      callback.close # Metal must retain its own native block copy.
      command.commit
      command.wait_until_completed
      buffer.contents.as(UInt32*).value.should eq(42)
      MetalSpecBlocks.completions.should eq(1)
    ensure
      owned.reverse_each(&.close)
      device.close
    end
  end
end

it "keeps typed bindings alive even for native unretained command buffers" do
  Metal.autoreleasepool do
    device = Metal::Device.default
    buffer = device.new_buffer(4_u64)
    queue = device.new_command_queue.not_nil!
    command = queue.command_buffer_with_unretained_references.not_nil!
    before = buffer.send("retainCount", UInt64)
    encoder = command.compute_encoder
    encoder.buffer(buffer, 0_u64, 0_u64)
    handles = [buffer.to_unsafe]
    offsets = StaticArray[0_u64]
    encoder.set_buffers_offsets_with_range(Metal::ObjectPointer(Metal::Buffer).new(handles.to_unsafe), offsets.to_unsafe, LibMetal::Range.new(location: 0_u64, length: 1_u64))
    encoder.end_encoding
    encoder.close
    buffer.send("retainCount", UInt64).should be > before
    command.close
    queue.close
    buffer.close
    device.close
  end
end
