# Generated from the Metal SDK: named selectors on their declared types.

module Metal
  alias Origin = LibMetal::Origin

  alias Size = LibMetal::Size

  alias Region = LibMetal::Region

  alias SamplePosition = LibMetal::SamplePosition

  alias ResourceID = LibMetal::ResourceID

  alias TextureSwizzleChannels = LibMetal::TextureSwizzleChannels

  alias CounterResultTimestamp = LibMetal::CounterResultTimestamp

  alias CounterResultStageUtilization = LibMetal::CounterResultStageUtilization

  alias CounterResultStatistic = LibMetal::CounterResultStatistic

  alias Metal4TimestampHeapEntry = LibMetal::Metal4TimestampHeapEntry

  alias AccelerationStructureSizes = LibMetal::AccelerationStructureSizes

  alias SizeAndAlign = LibMetal::SizeAndAlign

  alias MapIndirectArguments = LibMetal::MapIndirectArguments

  alias ClearColor = LibMetal::ClearColor

  alias DispatchThreadgroupsIndirectArguments = LibMetal::DispatchThreadgroupsIndirectArguments

  alias DispatchThreadsIndirectArguments = LibMetal::DispatchThreadsIndirectArguments

  alias StageInRegionIndirectArguments = LibMetal::StageInRegionIndirectArguments

  alias ScissorRect = LibMetal::ScissorRect

  alias Viewport = LibMetal::Viewport

  alias DrawPrimitivesIndirectArguments = LibMetal::DrawPrimitivesIndirectArguments

  alias DrawIndexedPrimitivesIndirectArguments = LibMetal::DrawIndexedPrimitivesIndirectArguments

  alias VertexAmplificationViewMapping = LibMetal::VertexAmplificationViewMapping

  alias DrawPatchIndirectArguments = LibMetal::DrawPatchIndirectArguments

  alias QuadTessellationFactorsHalf = LibMetal::QuadTessellationFactorsHalf

  alias TriangleTessellationFactorsHalf = LibMetal::TriangleTessellationFactorsHalf

  alias Metal4BufferRange = LibMetal::Metal4BufferRange

  alias PackedFloat3 = LibMetal::PackedFloat3

  alias PackedFloatQuaternion = LibMetal::PackedFloatQuaternion

  alias PackedFloat4x3 = LibMetal::PackedFloat4x3

  alias AxisAlignedBoundingBox = LibMetal::AxisAlignedBoundingBox

  alias ComponentTransform = LibMetal::ComponentTransform

  alias AccelerationStructureInstanceDescriptor = LibMetal::AccelerationStructureInstanceDescriptor

  alias AccelerationStructureUserIDInstanceDescriptor = LibMetal::AccelerationStructureUserIDInstanceDescriptor

  alias AccelerationStructureMotionInstanceDescriptor = LibMetal::AccelerationStructureMotionInstanceDescriptor

  alias IndirectAccelerationStructureInstanceDescriptor = LibMetal::IndirectAccelerationStructureInstanceDescriptor

  alias IndirectAccelerationStructureMotionInstanceDescriptor = LibMetal::IndirectAccelerationStructureMotionInstanceDescriptor

  alias Metal4UpdateSparseTextureMappingOperation = LibMetal::Metal4UpdateSparseTextureMappingOperation

  alias Metal4CopySparseTextureMappingOperation = LibMetal::Metal4CopySparseTextureMappingOperation

  alias Metal4UpdateSparseBufferMappingOperation = LibMetal::Metal4UpdateSparseBufferMappingOperation

  alias Metal4CopySparseBufferMappingOperation = LibMetal::Metal4CopySparseBufferMappingOperation

  alias IndirectCommandBufferExecutionRange = LibMetal::IndirectCommandBufferExecutionRange

  alias IntersectionFunctionBufferArguments = LibMetal::IntersectionFunctionBufferArguments

  class CommandEncoder < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLCommandEncoder endEncoding]
    def end_encoding : Nil
      self.send("endEncoding", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandEncoder barrierAfterQueueStages:beforeStages:]
    def barrier_after_queue_stages_before_stages(after_queue_stages : Stages, before_stages : Stages) : Nil
      self.send("barrierAfterQueueStages:beforeStages:", Void, after_queue_stages.value, before_stages.value)
    ensure
      Metal.keep_alive({self, after_queue_stages, before_stages})
    end

    # -[MTLCommandEncoder insertDebugSignpost:]
    def insert_debug_signpost(string : String) : Nil
      self.send("insertDebugSignpost:", Void, Object.string_handle(string))
    ensure
      Metal.keep_alive({self, string})
    end

    # -[MTLCommandEncoder pushDebugGroup:]
    def push_debug_group(string : String) : Nil
      self.send("pushDebugGroup:", Void, Object.string_handle(string))
    ensure
      Metal.keep_alive({self, string})
    end

    # -[MTLCommandEncoder popDebugGroup]
    def pop_debug_group : Nil
      self.send("popDebugGroup", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandEncoder device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandEncoder label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandEncoder setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end
  end

  class Allocation < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLAllocation allocatedSize]
    def allocated_size : UInt64
      self.send("allocatedSize", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class Resource < Allocation
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLResource setPurgeableState:]
    def set_purgeable_state(state : PurgeableState) : PurgeableState
      PurgeableState.new(self.send("setPurgeableState:", UInt64, state.value))
    ensure
      Metal.keep_alive({self, state})
    end

    # -[MTLResource makeAliasable]
    def make_aliasable : Nil
      self.send("makeAliasable", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResource isAliasable]
    def is_aliasable : Bool
      self.send("isAliasable", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResource setOwnerWithIdentity:]
    def set_owner_with_identity(task_id_token : UInt32) : Int32
      self.send("setOwnerWithIdentity:", Int32, task_id_token)
    ensure
      Metal.keep_alive({self, task_id_token})
    end

    # -[MTLResource label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResource setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLResource device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResource cpuCacheMode]
    def cpu_cache_mode : CPUCacheMode
      CPUCacheMode.new(self.send("cpuCacheMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResource storageMode]
    def storage_mode : StorageMode
      StorageMode.new(self.send("storageMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResource hazardTrackingMode]
    def hazard_tracking_mode : HazardTrackingMode
      HazardTrackingMode.new(self.send("hazardTrackingMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResource resourceOptions]
    def resource_options : ResourceOptions
      ResourceOptions.new(self.send("resourceOptions", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResource heap]
    def heap : Heap | Nil
      Heap.from_native(self.send("heap", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResource heapOffset]
    def heap_offset : UInt64
      self.send("heapOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResource allocatedSize]
    def allocated_size : UInt64
      self.send("allocatedSize", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class TensorExtents < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLTensorExtents"), owned: true)
    end

    # -[MTLTensorExtents initWithRank:values:]
    def init_with_rank_values(rank : UInt64, values : Pointer(Int64)) : TensorExtents | Nil
      TensorExtents.from_native(self.send("initWithRank:values:", Pointer(Void), rank, values), owned: true)
    ensure
      Metal.keep_alive({self, rank, values})
    end

    # -[MTLTensorExtents extentAtDimensionIndex:]
    def extent_at_dimension_index(dimension_index : UInt64) : Int64
      self.send("extentAtDimensionIndex:", Int64, dimension_index)
    ensure
      Metal.keep_alive({self, dimension_index})
    end

    # -[MTLTensorExtents rank]
    def rank : UInt64
      self.send("rank", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class TensorDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLTensorDescriptor"), owned: true)
    end

    # -[MTLTensorDescriptor dimensions]
    def dimensions : TensorExtents
      TensorExtents.from_native(self.send("dimensions", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensorDescriptor setDimensions:]
    def dimensions=(dimensions : TensorExtents) : Nil
      self.send("setDimensions:", Void, dimensions.to_unsafe)
    ensure
      Metal.keep_alive({self, dimensions})
    end

    # -[MTLTensorDescriptor strides]
    def strides : TensorExtents | Nil
      TensorExtents.from_native(self.send("strides", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensorDescriptor setStrides:]
    def strides=(strides : TensorExtents | Nil) : Nil
      self.send("setStrides:", Void, (strides ? strides.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, strides})
    end

    # -[MTLTensorDescriptor dataType]
    def data_type : TensorDataType
      TensorDataType.new(self.send("dataType", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensorDescriptor setDataType:]
    def data_type=(data_type : TensorDataType) : Nil
      self.send("setDataType:", Void, data_type.value)
    ensure
      Metal.keep_alive({self, data_type})
    end

    # -[MTLTensorDescriptor usage]
    def usage : TensorUsage
      TensorUsage.new(self.send("usage", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensorDescriptor setUsage:]
    def usage=(usage : TensorUsage) : Nil
      self.send("setUsage:", Void, usage.value)
    ensure
      Metal.keep_alive({self, usage})
    end

    # -[MTLTensorDescriptor resourceOptions]
    def resource_options : ResourceOptions
      ResourceOptions.new(self.send("resourceOptions", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensorDescriptor setResourceOptions:]
    def resource_options=(resource_options : ResourceOptions) : Nil
      self.send("setResourceOptions:", Void, resource_options.value)
    ensure
      Metal.keep_alive({self, resource_options})
    end

    # -[MTLTensorDescriptor cpuCacheMode]
    def cpu_cache_mode : CPUCacheMode
      CPUCacheMode.new(self.send("cpuCacheMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensorDescriptor setCpuCacheMode:]
    def cpu_cache_mode=(cpu_cache_mode : CPUCacheMode) : Nil
      self.send("setCpuCacheMode:", Void, cpu_cache_mode.value)
    ensure
      Metal.keep_alive({self, cpu_cache_mode})
    end

    # -[MTLTensorDescriptor storageMode]
    def storage_mode : StorageMode
      StorageMode.new(self.send("storageMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensorDescriptor setStorageMode:]
    def storage_mode=(storage_mode : StorageMode) : Nil
      self.send("setStorageMode:", Void, storage_mode.value)
    ensure
      Metal.keep_alive({self, storage_mode})
    end

    # -[MTLTensorDescriptor hazardTrackingMode]
    def hazard_tracking_mode : HazardTrackingMode
      HazardTrackingMode.new(self.send("hazardTrackingMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensorDescriptor setHazardTrackingMode:]
    def hazard_tracking_mode=(hazard_tracking_mode : HazardTrackingMode) : Nil
      self.send("setHazardTrackingMode:", Void, hazard_tracking_mode.value)
    ensure
      Metal.keep_alive({self, hazard_tracking_mode})
    end
  end

  class Tensor < Resource
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLTensor replaceSliceOrigin:sliceDimensions:withBytes:strides:]
    def replace_slice_origin_slice_dimensions_with_bytes_strides(slice_origin : TensorExtents, slice_dimensions : TensorExtents, bytes : Pointer(Void), strides : TensorExtents) : Nil
      self.send("replaceSliceOrigin:sliceDimensions:withBytes:strides:", Void, slice_origin.to_unsafe, slice_dimensions.to_unsafe, bytes, strides.to_unsafe)
    ensure
      Metal.keep_alive({self, slice_origin, slice_dimensions, bytes, strides})
    end

    # -[MTLTensor getBytes:strides:fromSliceOrigin:sliceDimensions:]
    def get_bytes_strides_from_slice_origin_slice_dimensions(bytes : Pointer(Void), strides : TensorExtents, slice_origin : TensorExtents, slice_dimensions : TensorExtents) : Nil
      self.send("getBytes:strides:fromSliceOrigin:sliceDimensions:", Void, bytes, strides.to_unsafe, slice_origin.to_unsafe, slice_dimensions.to_unsafe)
    ensure
      Metal.keep_alive({self, bytes, strides, slice_origin, slice_dimensions})
    end

    # -[MTLTensor gpuResourceID]
    def gpu_resource_id : LibMetal::ResourceID
      self.send("gpuResourceID", LibMetal::ResourceID)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensor buffer]
    def buffer : Buffer | Nil
      Buffer.from_native(self.send("buffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensor bufferOffset]
    def buffer_offset : UInt64
      self.send("bufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensor strides]
    def strides : TensorExtents | Nil
      TensorExtents.from_native(self.send("strides", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensor dimensions]
    def dimensions : TensorExtents
      TensorExtents.from_native(self.send("dimensions", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensor dataType]
    def data_type : TensorDataType
      TensorDataType.new(self.send("dataType", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensor usage]
    def usage : TensorUsage
      TensorUsage.new(self.send("usage", UInt64))
    ensure
      Metal.keep_alive({self})
    end
  end

  class Buffer < Resource
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLBuffer contents]
    def contents : Pointer(Void)
      self.send("contents", Pointer(Void))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBuffer didModifyRange:]
    def did_modify_range(range : LibMetal::Range) : Nil
      self.send("didModifyRange:", Void, range)
    ensure
      Metal.keep_alive({self, range})
    end

    # -[MTLBuffer newTextureWithDescriptor:offset:bytesPerRow:]
    def new_texture_with_descriptor_offset_bytes_per_row(descriptor : TextureDescriptor, offset : UInt64, bytes_per_row : UInt64) : Texture | Nil
      Texture.from_native(self.send("newTextureWithDescriptor:offset:bytesPerRow:", Pointer(Void), descriptor.to_unsafe, offset, bytes_per_row), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, offset, bytes_per_row})
    end

    # -[MTLBuffer newTensorWithDescriptor:offset:error:]
    def new_tensor_with_descriptor_offset_error(descriptor : TensorDescriptor, offset : UInt64, error : ObjectPointer(NativeError)) : Tensor | Nil
      Tensor.from_native(self.send("newTensorWithDescriptor:offset:error:", Pointer(Void), descriptor.to_unsafe, offset, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, offset, error})
    end

    # -[MTLBuffer addDebugMarker:range:]
    def add_debug_marker_range(marker : String, range : LibMetal::Range) : Nil
      self.send("addDebugMarker:range:", Void, Object.string_handle(marker), range)
    ensure
      Metal.keep_alive({self, marker, range})
    end

    # -[MTLBuffer removeAllDebugMarkers]
    def remove_all_debug_markers : Nil
      self.send("removeAllDebugMarkers", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBuffer newRemoteBufferViewForDevice:]
    def new_remote_buffer_view_for_device(device : Device) : Buffer | Nil
      Buffer.from_native(self.send("newRemoteBufferViewForDevice:", Pointer(Void), device.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, device})
    end

    # -[MTLBuffer length]
    def length : UInt64
      self.send("length", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBuffer remoteStorageBuffer]
    def remote_storage_buffer : Buffer
      Buffer.from_native(self.send("remoteStorageBuffer", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBuffer gpuAddress]
    def gpu_address : UInt64
      self.send("gpuAddress", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBuffer sparseBufferTier]
    def sparse_buffer_tier : BufferSparseTier
      BufferSparseTier.new(self.send("sparseBufferTier", Int64))
    ensure
      Metal.keep_alive({self})
    end
  end

  class SharedTextureHandle < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLSharedTextureHandle"), owned: true)
    end

    # -[MTLSharedTextureHandle device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSharedTextureHandle label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end
  end

  class TextureDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLTextureDescriptor"), owned: true)
    end

    # +[MTLTextureDescriptor texture2DDescriptorWithPixelFormat:width:height:mipmapped:]
    def self.texture2_d_descriptor_with_pixel_format_width_height_mipmapped(pixel_format : PixelFormat, width : UInt64, height : UInt64, mipmapped : Bool) : TextureDescriptor
      TextureDescriptor.from_native(Object.new(LibMetal.get_class("MTLTextureDescriptor")).send("texture2DDescriptorWithPixelFormat:width:height:mipmapped:", Pointer(Void), pixel_format.value, width, height, mipmapped), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil, pixel_format, width, height, mipmapped})
    end

    # +[MTLTextureDescriptor textureCubeDescriptorWithPixelFormat:size:mipmapped:]
    def self.texture_cube_descriptor_with_pixel_format_size_mipmapped(pixel_format : PixelFormat, size : UInt64, mipmapped : Bool) : TextureDescriptor
      TextureDescriptor.from_native(Object.new(LibMetal.get_class("MTLTextureDescriptor")).send("textureCubeDescriptorWithPixelFormat:size:mipmapped:", Pointer(Void), pixel_format.value, size, mipmapped), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil, pixel_format, size, mipmapped})
    end

    # +[MTLTextureDescriptor textureBufferDescriptorWithPixelFormat:width:resourceOptions:usage:]
    def self.texture_buffer_descriptor_with_pixel_format_width_resource_options_usage(pixel_format : PixelFormat, width : UInt64, resource_options : ResourceOptions, usage : TextureUsage) : TextureDescriptor
      TextureDescriptor.from_native(Object.new(LibMetal.get_class("MTLTextureDescriptor")).send("textureBufferDescriptorWithPixelFormat:width:resourceOptions:usage:", Pointer(Void), pixel_format.value, width, resource_options.value, usage.value), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil, pixel_format, width, resource_options, usage})
    end

    # -[MTLTextureDescriptor textureType]
    def texture_type : TextureType
      TextureType.new(self.send("textureType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureDescriptor setTextureType:]
    def texture_type=(texture_type : TextureType) : Nil
      self.send("setTextureType:", Void, texture_type.value)
    ensure
      Metal.keep_alive({self, texture_type})
    end

    # -[MTLTextureDescriptor pixelFormat]
    def pixel_format : PixelFormat
      PixelFormat.new(self.send("pixelFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureDescriptor setPixelFormat:]
    def pixel_format=(pixel_format : PixelFormat) : Nil
      self.send("setPixelFormat:", Void, pixel_format.value)
    ensure
      Metal.keep_alive({self, pixel_format})
    end

    # -[MTLTextureDescriptor width]
    def width : UInt64
      self.send("width", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureDescriptor setWidth:]
    def width=(width : UInt64) : Nil
      self.send("setWidth:", Void, width)
    ensure
      Metal.keep_alive({self, width})
    end

    # -[MTLTextureDescriptor height]
    def height : UInt64
      self.send("height", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureDescriptor setHeight:]
    def height=(height : UInt64) : Nil
      self.send("setHeight:", Void, height)
    ensure
      Metal.keep_alive({self, height})
    end

    # -[MTLTextureDescriptor depth]
    def depth : UInt64
      self.send("depth", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureDescriptor setDepth:]
    def depth=(depth : UInt64) : Nil
      self.send("setDepth:", Void, depth)
    ensure
      Metal.keep_alive({self, depth})
    end

    # -[MTLTextureDescriptor mipmapLevelCount]
    def mipmap_level_count : UInt64
      self.send("mipmapLevelCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureDescriptor setMipmapLevelCount:]
    def mipmap_level_count=(mipmap_level_count : UInt64) : Nil
      self.send("setMipmapLevelCount:", Void, mipmap_level_count)
    ensure
      Metal.keep_alive({self, mipmap_level_count})
    end

    # -[MTLTextureDescriptor sampleCount]
    def sample_count : UInt64
      self.send("sampleCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureDescriptor setSampleCount:]
    def sample_count=(sample_count : UInt64) : Nil
      self.send("setSampleCount:", Void, sample_count)
    ensure
      Metal.keep_alive({self, sample_count})
    end

    # -[MTLTextureDescriptor arrayLength]
    def array_length : UInt64
      self.send("arrayLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureDescriptor setArrayLength:]
    def array_length=(array_length : UInt64) : Nil
      self.send("setArrayLength:", Void, array_length)
    ensure
      Metal.keep_alive({self, array_length})
    end

    # -[MTLTextureDescriptor resourceOptions]
    def resource_options : ResourceOptions
      ResourceOptions.new(self.send("resourceOptions", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureDescriptor setResourceOptions:]
    def resource_options=(resource_options : ResourceOptions) : Nil
      self.send("setResourceOptions:", Void, resource_options.value)
    ensure
      Metal.keep_alive({self, resource_options})
    end

    # -[MTLTextureDescriptor cpuCacheMode]
    def cpu_cache_mode : CPUCacheMode
      CPUCacheMode.new(self.send("cpuCacheMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureDescriptor setCpuCacheMode:]
    def cpu_cache_mode=(cpu_cache_mode : CPUCacheMode) : Nil
      self.send("setCpuCacheMode:", Void, cpu_cache_mode.value)
    ensure
      Metal.keep_alive({self, cpu_cache_mode})
    end

    # -[MTLTextureDescriptor storageMode]
    def storage_mode : StorageMode
      StorageMode.new(self.send("storageMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureDescriptor setStorageMode:]
    def storage_mode=(storage_mode : StorageMode) : Nil
      self.send("setStorageMode:", Void, storage_mode.value)
    ensure
      Metal.keep_alive({self, storage_mode})
    end

    # -[MTLTextureDescriptor hazardTrackingMode]
    def hazard_tracking_mode : HazardTrackingMode
      HazardTrackingMode.new(self.send("hazardTrackingMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureDescriptor setHazardTrackingMode:]
    def hazard_tracking_mode=(hazard_tracking_mode : HazardTrackingMode) : Nil
      self.send("setHazardTrackingMode:", Void, hazard_tracking_mode.value)
    ensure
      Metal.keep_alive({self, hazard_tracking_mode})
    end

    # -[MTLTextureDescriptor usage]
    def usage : TextureUsage
      TextureUsage.new(self.send("usage", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureDescriptor setUsage:]
    def usage=(usage : TextureUsage) : Nil
      self.send("setUsage:", Void, usage.value)
    ensure
      Metal.keep_alive({self, usage})
    end

    # -[MTLTextureDescriptor allowGPUOptimizedContents]
    def allow_gpu_optimized_contents : Bool
      self.send("allowGPUOptimizedContents", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureDescriptor setAllowGPUOptimizedContents:]
    def allow_gpu_optimized_contents=(allow_gpu_optimized_contents : Bool) : Nil
      self.send("setAllowGPUOptimizedContents:", Void, allow_gpu_optimized_contents)
    ensure
      Metal.keep_alive({self, allow_gpu_optimized_contents})
    end

    # -[MTLTextureDescriptor compressionType]
    def compression_type : TextureCompressionType
      TextureCompressionType.new(self.send("compressionType", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureDescriptor setCompressionType:]
    def compression_type=(compression_type : TextureCompressionType) : Nil
      self.send("setCompressionType:", Void, compression_type.value)
    ensure
      Metal.keep_alive({self, compression_type})
    end

    # -[MTLTextureDescriptor swizzle]
    def swizzle : LibMetal::TextureSwizzleChannels
      self.send("swizzle", LibMetal::TextureSwizzleChannels)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureDescriptor setSwizzle:]
    def swizzle=(swizzle : LibMetal::TextureSwizzleChannels) : Nil
      self.send("setSwizzle:", Void, swizzle)
    ensure
      Metal.keep_alive({self, swizzle})
    end

    # -[MTLTextureDescriptor placementSparsePageSize]
    def placement_sparse_page_size : SparsePageSize
      SparsePageSize.new(self.send("placementSparsePageSize", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureDescriptor setPlacementSparsePageSize:]
    def placement_sparse_page_size=(placement_sparse_page_size : SparsePageSize) : Nil
      self.send("setPlacementSparsePageSize:", Void, placement_sparse_page_size.value)
    ensure
      Metal.keep_alive({self, placement_sparse_page_size})
    end
  end

  class TextureViewDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLTextureViewDescriptor"), owned: true)
    end

    # -[MTLTextureViewDescriptor pixelFormat]
    def pixel_format : PixelFormat
      PixelFormat.new(self.send("pixelFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureViewDescriptor setPixelFormat:]
    def pixel_format=(pixel_format : PixelFormat) : Nil
      self.send("setPixelFormat:", Void, pixel_format.value)
    ensure
      Metal.keep_alive({self, pixel_format})
    end

    # -[MTLTextureViewDescriptor textureType]
    def texture_type : TextureType
      TextureType.new(self.send("textureType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureViewDescriptor setTextureType:]
    def texture_type=(texture_type : TextureType) : Nil
      self.send("setTextureType:", Void, texture_type.value)
    ensure
      Metal.keep_alive({self, texture_type})
    end

    # -[MTLTextureViewDescriptor levelRange]
    def level_range : LibMetal::Range
      self.send("levelRange", LibMetal::Range)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureViewDescriptor setLevelRange:]
    def level_range=(level_range : LibMetal::Range) : Nil
      self.send("setLevelRange:", Void, level_range)
    ensure
      Metal.keep_alive({self, level_range})
    end

    # -[MTLTextureViewDescriptor sliceRange]
    def slice_range : LibMetal::Range
      self.send("sliceRange", LibMetal::Range)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureViewDescriptor setSliceRange:]
    def slice_range=(slice_range : LibMetal::Range) : Nil
      self.send("setSliceRange:", Void, slice_range)
    ensure
      Metal.keep_alive({self, slice_range})
    end

    # -[MTLTextureViewDescriptor swizzle]
    def swizzle : LibMetal::TextureSwizzleChannels
      self.send("swizzle", LibMetal::TextureSwizzleChannels)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureViewDescriptor setSwizzle:]
    def swizzle=(swizzle : LibMetal::TextureSwizzleChannels) : Nil
      self.send("setSwizzle:", Void, swizzle)
    ensure
      Metal.keep_alive({self, swizzle})
    end
  end

  class Texture < Resource
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLTexture getBytes:bytesPerRow:bytesPerImage:fromRegion:mipmapLevel:slice:]
    def get_bytes_bytes_per_row_bytes_per_image_from_region_mipmap_level_slice(pixel_bytes : Pointer(Void), bytes_per_row : UInt64, bytes_per_image : UInt64, region : LibMetal::Region, level : UInt64, slice : UInt64) : Nil
      self.send("getBytes:bytesPerRow:bytesPerImage:fromRegion:mipmapLevel:slice:", Void, pixel_bytes, bytes_per_row, bytes_per_image, region, level, slice)
    ensure
      Metal.keep_alive({self, pixel_bytes, bytes_per_row, bytes_per_image, region, level, slice})
    end

    # -[MTLTexture replaceRegion:mipmapLevel:slice:withBytes:bytesPerRow:bytesPerImage:]
    def replace_region_mipmap_level_slice_with_bytes_bytes_per_row_bytes_per_image(region : LibMetal::Region, level : UInt64, slice : UInt64, pixel_bytes : Pointer(Void), bytes_per_row : UInt64, bytes_per_image : UInt64) : Nil
      self.send("replaceRegion:mipmapLevel:slice:withBytes:bytesPerRow:bytesPerImage:", Void, region, level, slice, pixel_bytes, bytes_per_row, bytes_per_image)
    ensure
      Metal.keep_alive({self, region, level, slice, pixel_bytes, bytes_per_row, bytes_per_image})
    end

    # -[MTLTexture getBytes:bytesPerRow:fromRegion:mipmapLevel:]
    def get_bytes_bytes_per_row_from_region_mipmap_level(pixel_bytes : Pointer(Void), bytes_per_row : UInt64, region : LibMetal::Region, level : UInt64) : Nil
      self.send("getBytes:bytesPerRow:fromRegion:mipmapLevel:", Void, pixel_bytes, bytes_per_row, region, level)
    ensure
      Metal.keep_alive({self, pixel_bytes, bytes_per_row, region, level})
    end

    # -[MTLTexture replaceRegion:mipmapLevel:withBytes:bytesPerRow:]
    def replace_region_mipmap_level_with_bytes_bytes_per_row(region : LibMetal::Region, level : UInt64, pixel_bytes : Pointer(Void), bytes_per_row : UInt64) : Nil
      self.send("replaceRegion:mipmapLevel:withBytes:bytesPerRow:", Void, region, level, pixel_bytes, bytes_per_row)
    ensure
      Metal.keep_alive({self, region, level, pixel_bytes, bytes_per_row})
    end

    # -[MTLTexture newTextureViewWithPixelFormat:]
    def new_texture_view_with_pixel_format(pixel_format : PixelFormat) : Texture | Nil
      Texture.from_native(self.send("newTextureViewWithPixelFormat:", Pointer(Void), pixel_format.value), owned: true)
    ensure
      Metal.keep_alive({self, pixel_format})
    end

    # -[MTLTexture newTextureViewWithPixelFormat:textureType:levels:slices:]
    def new_texture_view_with_pixel_format_texture_type_levels_slices(pixel_format : PixelFormat, texture_type : TextureType, level_range : LibMetal::Range, slice_range : LibMetal::Range) : Texture | Nil
      Texture.from_native(self.send("newTextureViewWithPixelFormat:textureType:levels:slices:", Pointer(Void), pixel_format.value, texture_type.value, level_range, slice_range), owned: true)
    ensure
      Metal.keep_alive({self, pixel_format, texture_type, level_range, slice_range})
    end

    # -[MTLTexture newSharedTextureHandle]
    def new_shared_texture_handle : SharedTextureHandle | Nil
      SharedTextureHandle.from_native(self.send("newSharedTextureHandle", Pointer(Void)), owned: true)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture newTextureViewWithDescriptor:]
    def new_texture_view_with_descriptor(descriptor : TextureViewDescriptor) : Texture | Nil
      Texture.from_native(self.send("newTextureViewWithDescriptor:", Pointer(Void), descriptor.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLTexture newRemoteTextureViewForDevice:]
    def new_remote_texture_view_for_device(device : Device) : Texture | Nil
      Texture.from_native(self.send("newRemoteTextureViewForDevice:", Pointer(Void), device.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, device})
    end

    # -[MTLTexture newTextureViewWithPixelFormat:textureType:levels:slices:swizzle:]
    def new_texture_view_with_pixel_format_texture_type_levels_slices_swizzle(pixel_format : PixelFormat, texture_type : TextureType, level_range : LibMetal::Range, slice_range : LibMetal::Range, swizzle : LibMetal::TextureSwizzleChannels) : Texture | Nil
      Texture.from_native(self.send("newTextureViewWithPixelFormat:textureType:levels:slices:swizzle:", Pointer(Void), pixel_format.value, texture_type.value, level_range, slice_range, swizzle), owned: true)
    ensure
      Metal.keep_alive({self, pixel_format, texture_type, level_range, slice_range, swizzle})
    end

    # -[MTLTexture rootResource]
    def root_resource : Resource | Nil
      Resource.from_native(self.send("rootResource", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture parentTexture]
    def parent_texture : Texture | Nil
      Texture.from_native(self.send("parentTexture", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture parentRelativeLevel]
    def parent_relative_level : UInt64
      self.send("parentRelativeLevel", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture parentRelativeSlice]
    def parent_relative_slice : UInt64
      self.send("parentRelativeSlice", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture buffer]
    def buffer : Buffer | Nil
      Buffer.from_native(self.send("buffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture bufferOffset]
    def buffer_offset : UInt64
      self.send("bufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture bufferBytesPerRow]
    def buffer_bytes_per_row : UInt64
      self.send("bufferBytesPerRow", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture iosurface]
    def iosurface : IOSurface | Nil
      IOSurface.from_native(self.send("iosurface", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture iosurfacePlane]
    def iosurface_plane : UInt64
      self.send("iosurfacePlane", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture textureType]
    def texture_type : TextureType
      TextureType.new(self.send("textureType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture pixelFormat]
    def pixel_format : PixelFormat
      PixelFormat.new(self.send("pixelFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture width]
    def width : UInt64
      self.send("width", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture height]
    def height : UInt64
      self.send("height", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture depth]
    def depth : UInt64
      self.send("depth", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture mipmapLevelCount]
    def mipmap_level_count : UInt64
      self.send("mipmapLevelCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture sampleCount]
    def sample_count : UInt64
      self.send("sampleCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture arrayLength]
    def array_length : UInt64
      self.send("arrayLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture usage]
    def usage : TextureUsage
      TextureUsage.new(self.send("usage", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture isShareable]
    def shareable : Bool
      self.send("isShareable", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture isFramebufferOnly]
    def framebuffer_only : Bool
      self.send("isFramebufferOnly", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture firstMipmapInTail]
    def first_mipmap_in_tail : UInt64
      self.send("firstMipmapInTail", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture tailSizeInBytes]
    def tail_size_in_bytes : UInt64
      self.send("tailSizeInBytes", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture isSparse]
    def is_sparse : Bool
      self.send("isSparse", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture allowGPUOptimizedContents]
    def allow_gpu_optimized_contents : Bool
      self.send("allowGPUOptimizedContents", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture compressionType]
    def compression_type : TextureCompressionType
      TextureCompressionType.new(self.send("compressionType", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture gpuResourceID]
    def gpu_resource_id : LibMetal::ResourceID
      self.send("gpuResourceID", LibMetal::ResourceID)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture remoteStorageTexture]
    def remote_storage_texture : Texture
      Texture.from_native(self.send("remoteStorageTexture", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture swizzle]
    def swizzle : LibMetal::TextureSwizzleChannels
      self.send("swizzle", LibMetal::TextureSwizzleChannels)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTexture sparseTextureTier]
    def sparse_texture_tier : TextureSparseTier
      TextureSparseTier.new(self.send("sparseTextureTier", Int64))
    ensure
      Metal.keep_alive({self})
    end
  end

  class Type < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLType"), owned: true)
    end

    # -[MTLType dataType]
    def data_type : DataType
      DataType.new(self.send("dataType", UInt64))
    ensure
      Metal.keep_alive({self})
    end
  end

  class StructMember < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLStructMember"), owned: true)
    end

    # -[MTLStructMember structType]
    def struct_type : StructType | Nil
      StructType.from_native(self.send("structType", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStructMember arrayType]
    def array_type : ArrayType | Nil
      ArrayType.from_native(self.send("arrayType", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStructMember textureReferenceType]
    def texture_reference_type : TextureReferenceType | Nil
      TextureReferenceType.from_native(self.send("textureReferenceType", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStructMember pointerType]
    def pointer_type : PointerType | Nil
      PointerType.from_native(self.send("pointerType", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStructMember tensorReferenceType]
    def tensor_reference_type : TensorReferenceType | Nil
      TensorReferenceType.from_native(self.send("tensorReferenceType", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStructMember name]
    def name : String
      Object.read_string(self.send("name", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStructMember offset]
    def offset : UInt64
      self.send("offset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStructMember dataType]
    def data_type : DataType
      DataType.new(self.send("dataType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStructMember argumentIndex]
    def argument_index : UInt64
      self.send("argumentIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class StructType < Type
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLStructType"), owned: true)
    end

    # -[MTLStructType memberByName:]
    def member_by_name(name : String) : StructMember | Nil
      StructMember.from_native(self.send("memberByName:", Pointer(Void), Object.string_handle(name)), owned: false)
    ensure
      Metal.keep_alive({self, name})
    end

    # -[MTLStructType members]
    def members : NativeArray(StructMember)
      NativeArray(StructMember).from_native(self.send("members", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end
  end

  class ArrayType < Type
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLArrayType"), owned: true)
    end

    # -[MTLArrayType elementStructType]
    def element_struct_type : StructType | Nil
      StructType.from_native(self.send("elementStructType", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArrayType elementArrayType]
    def element_array_type : ArrayType | Nil
      ArrayType.from_native(self.send("elementArrayType", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArrayType elementTextureReferenceType]
    def element_texture_reference_type : TextureReferenceType | Nil
      TextureReferenceType.from_native(self.send("elementTextureReferenceType", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArrayType elementPointerType]
    def element_pointer_type : PointerType | Nil
      PointerType.from_native(self.send("elementPointerType", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArrayType elementTensorReferenceType]
    def element_tensor_reference_type : TensorReferenceType | Nil
      TensorReferenceType.from_native(self.send("elementTensorReferenceType", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArrayType elementType]
    def element_type : DataType
      DataType.new(self.send("elementType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArrayType arrayLength]
    def array_length : UInt64
      self.send("arrayLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArrayType stride]
    def stride : UInt64
      self.send("stride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArrayType argumentIndexStride]
    def argument_index_stride : UInt64
      self.send("argumentIndexStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class PointerType < Type
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLPointerType"), owned: true)
    end

    # -[MTLPointerType elementStructType]
    def element_struct_type : StructType | Nil
      StructType.from_native(self.send("elementStructType", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLPointerType elementArrayType]
    def element_array_type : ArrayType | Nil
      ArrayType.from_native(self.send("elementArrayType", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLPointerType elementType]
    def element_type : DataType
      DataType.new(self.send("elementType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLPointerType access]
    def access : BindingAccess
      BindingAccess.new(self.send("access", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLPointerType alignment]
    def alignment : UInt64
      self.send("alignment", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLPointerType dataSize]
    def data_size : UInt64
      self.send("dataSize", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLPointerType elementIsArgumentBuffer]
    def element_is_argument_buffer : Bool
      self.send("elementIsArgumentBuffer", Bool)
    ensure
      Metal.keep_alive({self})
    end
  end

  class TextureReferenceType < Type
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLTextureReferenceType"), owned: true)
    end

    # -[MTLTextureReferenceType textureDataType]
    def texture_data_type : DataType
      DataType.new(self.send("textureDataType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureReferenceType textureType]
    def texture_type : TextureType
      TextureType.new(self.send("textureType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureReferenceType access]
    def access : BindingAccess
      BindingAccess.new(self.send("access", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureReferenceType isDepthTexture]
    def is_depth_texture : Bool
      self.send("isDepthTexture", Bool)
    ensure
      Metal.keep_alive({self})
    end
  end

  class TensorReferenceType < Type
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLTensorReferenceType"), owned: true)
    end

    # -[MTLTensorReferenceType tensorDataType]
    def tensor_data_type : TensorDataType
      TensorDataType.new(self.send("tensorDataType", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensorReferenceType indexType]
    def index_type : DataType
      DataType.new(self.send("indexType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensorReferenceType dimensions]
    def dimensions : TensorExtents | Nil
      TensorExtents.from_native(self.send("dimensions", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensorReferenceType access]
    def access : BindingAccess
      BindingAccess.new(self.send("access", UInt64))
    ensure
      Metal.keep_alive({self})
    end
  end

  class Argument < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLArgument"), owned: true)
    end

    # -[MTLArgument name]
    def name : String
      Object.read_string(self.send("name", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgument type]
    def type_ : ArgumentType
      ArgumentType.new(self.send("type", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgument access]
    def access : BindingAccess
      BindingAccess.new(self.send("access", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgument index]
    def index : UInt64
      self.send("index", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgument isActive]
    def active : Bool
      self.send("isActive", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgument bufferAlignment]
    def buffer_alignment : UInt64
      self.send("bufferAlignment", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgument bufferDataSize]
    def buffer_data_size : UInt64
      self.send("bufferDataSize", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgument bufferDataType]
    def buffer_data_type : DataType
      DataType.new(self.send("bufferDataType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgument bufferStructType]
    def buffer_struct_type : StructType | Nil
      StructType.from_native(self.send("bufferStructType", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgument bufferPointerType]
    def buffer_pointer_type : PointerType | Nil
      PointerType.from_native(self.send("bufferPointerType", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgument threadgroupMemoryAlignment]
    def threadgroup_memory_alignment : UInt64
      self.send("threadgroupMemoryAlignment", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgument threadgroupMemoryDataSize]
    def threadgroup_memory_data_size : UInt64
      self.send("threadgroupMemoryDataSize", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgument textureType]
    def texture_type : TextureType
      TextureType.new(self.send("textureType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgument textureDataType]
    def texture_data_type : DataType
      DataType.new(self.send("textureDataType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgument isDepthTexture]
    def is_depth_texture : Bool
      self.send("isDepthTexture", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgument arrayLength]
    def array_length : UInt64
      self.send("arrayLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class Binding < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLBinding name]
    def name : String
      Object.read_string(self.send("name", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBinding type]
    def type_ : BindingType
      BindingType.new(self.send("type", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBinding access]
    def access : BindingAccess
      BindingAccess.new(self.send("access", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBinding index]
    def index : UInt64
      self.send("index", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBinding isUsed]
    def used : Bool
      self.send("isUsed", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBinding isArgument]
    def argument : Bool
      self.send("isArgument", Bool)
    ensure
      Metal.keep_alive({self})
    end
  end

  class BufferBinding < Binding
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLBufferBinding bufferAlignment]
    def buffer_alignment : UInt64
      self.send("bufferAlignment", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBufferBinding bufferDataSize]
    def buffer_data_size : UInt64
      self.send("bufferDataSize", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBufferBinding bufferDataType]
    def buffer_data_type : DataType
      DataType.new(self.send("bufferDataType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBufferBinding bufferStructType]
    def buffer_struct_type : StructType | Nil
      StructType.from_native(self.send("bufferStructType", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBufferBinding bufferPointerType]
    def buffer_pointer_type : PointerType | Nil
      PointerType.from_native(self.send("bufferPointerType", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end
  end

  class ThreadgroupBinding < Binding
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLThreadgroupBinding threadgroupMemoryAlignment]
    def threadgroup_memory_alignment : UInt64
      self.send("threadgroupMemoryAlignment", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLThreadgroupBinding threadgroupMemoryDataSize]
    def threadgroup_memory_data_size : UInt64
      self.send("threadgroupMemoryDataSize", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class TextureBinding < Binding
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLTextureBinding textureType]
    def texture_type : TextureType
      TextureType.new(self.send("textureType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureBinding textureDataType]
    def texture_data_type : DataType
      DataType.new(self.send("textureDataType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureBinding isDepthTexture]
    def depth_texture : Bool
      self.send("isDepthTexture", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTextureBinding arrayLength]
    def array_length : UInt64
      self.send("arrayLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class ObjectPayloadBinding < Binding
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLObjectPayloadBinding objectPayloadAlignment]
    def object_payload_alignment : UInt64
      self.send("objectPayloadAlignment", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLObjectPayloadBinding objectPayloadDataSize]
    def object_payload_data_size : UInt64
      self.send("objectPayloadDataSize", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class TensorBinding < Binding
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLTensorBinding tensorDataType]
    def tensor_data_type : TensorDataType
      TensorDataType.new(self.send("tensorDataType", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensorBinding indexType]
    def index_type : DataType
      DataType.new(self.send("indexType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTensorBinding dimensions]
    def dimensions : TensorExtents | Nil
      TensorExtents.from_native(self.send("dimensions", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end
  end

  class FunctionConstantValues < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLFunctionConstantValues"), owned: true)
    end

    # -[MTLFunctionConstantValues setConstantValue:type:atIndex:]
    def set_constant_value_type_at_index(value : Pointer(Void), type_ : DataType, index : UInt64) : Nil
      self.send("setConstantValue:type:atIndex:", Void, value, type_.value, index)
    ensure
      Metal.keep_alive({self, value, type_, index})
    end

    # -[MTLFunctionConstantValues setConstantValues:type:withRange:]
    def set_constant_values_type_with_range(values : Pointer(Void), type_ : DataType, range : LibMetal::Range) : Nil
      self.send("setConstantValues:type:withRange:", Void, values, type_.value, range)
    ensure
      Metal.keep_alive({self, values, type_, range})
    end

    # -[MTLFunctionConstantValues setConstantValue:type:withName:]
    def set_constant_value_type_with_name(value : Pointer(Void), type_ : DataType, name : String) : Nil
      self.send("setConstantValue:type:withName:", Void, value, type_.value, Object.string_handle(name))
    ensure
      Metal.keep_alive({self, value, type_, name})
    end

    # -[MTLFunctionConstantValues reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end
  end

  class FunctionDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLFunctionDescriptor"), owned: true)
    end

    # +[MTLFunctionDescriptor functionDescriptor]
    def self.function_descriptor : FunctionDescriptor
      FunctionDescriptor.from_native(Object.new(LibMetal.get_class("MTLFunctionDescriptor")).send("functionDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLFunctionDescriptor name]
    def name : String | Nil
      Object.read_string(self.send("name", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionDescriptor setName:]
    def name=(name : String | Nil) : Nil
      self.send("setName:", Void, Object.string_handle(name))
    ensure
      Metal.keep_alive({self, name})
    end

    # -[MTLFunctionDescriptor specializedName]
    def specialized_name : String | Nil
      Object.read_string(self.send("specializedName", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionDescriptor setSpecializedName:]
    def specialized_name=(specialized_name : String | Nil) : Nil
      self.send("setSpecializedName:", Void, Object.string_handle(specialized_name))
    ensure
      Metal.keep_alive({self, specialized_name})
    end

    # -[MTLFunctionDescriptor constantValues]
    def constant_values : FunctionConstantValues | Nil
      FunctionConstantValues.from_native(self.send("constantValues", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionDescriptor setConstantValues:]
    def constant_values=(constant_values : FunctionConstantValues | Nil) : Nil
      self.send("setConstantValues:", Void, (constant_values ? constant_values.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, constant_values})
    end

    # -[MTLFunctionDescriptor options]
    def options : FunctionOptions
      FunctionOptions.new(self.send("options", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionDescriptor setOptions:]
    def options=(options : FunctionOptions) : Nil
      self.send("setOptions:", Void, options.value)
    ensure
      Metal.keep_alive({self, options})
    end

    # -[MTLFunctionDescriptor binaryArchives]
    def binary_archives : NativeArray(BinaryArchive) | Nil
      NativeArray(BinaryArchive).from_native(self.send("binaryArchives", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionDescriptor setBinaryArchives:]
    def binary_archives=(binary_archives : NativeArray(BinaryArchive) | Nil) : Nil
      self.send("setBinaryArchives:", Void, (binary_archives ? binary_archives.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, binary_archives})
    end
  end

  class IntersectionFunctionDescriptor < FunctionDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLIntersectionFunctionDescriptor"), owned: true)
    end
  end

  class VertexAttribute < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLVertexAttribute"), owned: true)
    end

    # -[MTLVertexAttribute name]
    def name : String
      Object.read_string(self.send("name", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLVertexAttribute attributeIndex]
    def attribute_index : UInt64
      self.send("attributeIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLVertexAttribute attributeType]
    def attribute_type : DataType
      DataType.new(self.send("attributeType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLVertexAttribute isActive]
    def active : Bool
      self.send("isActive", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLVertexAttribute isPatchData]
    def patch_data : Bool
      self.send("isPatchData", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLVertexAttribute isPatchControlPointData]
    def patch_control_point_data : Bool
      self.send("isPatchControlPointData", Bool)
    ensure
      Metal.keep_alive({self})
    end
  end

  class Attribute < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLAttribute"), owned: true)
    end

    # -[MTLAttribute name]
    def name : String
      Object.read_string(self.send("name", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAttribute attributeIndex]
    def attribute_index : UInt64
      self.send("attributeIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAttribute attributeType]
    def attribute_type : DataType
      DataType.new(self.send("attributeType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAttribute isActive]
    def active : Bool
      self.send("isActive", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAttribute isPatchData]
    def patch_data : Bool
      self.send("isPatchData", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAttribute isPatchControlPointData]
    def patch_control_point_data : Bool
      self.send("isPatchControlPointData", Bool)
    ensure
      Metal.keep_alive({self})
    end
  end

  class FunctionConstant < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLFunctionConstant"), owned: true)
    end

    # -[MTLFunctionConstant name]
    def name : String
      Object.read_string(self.send("name", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionConstant type]
    def type_ : DataType
      DataType.new(self.send("type", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionConstant index]
    def index : UInt64
      self.send("index", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionConstant required]
    def required : Bool
      self.send("required", Bool)
    ensure
      Metal.keep_alive({self})
    end
  end

  class Function < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLFunction newArgumentEncoderWithBufferIndex:]
    def new_argument_encoder_with_buffer_index(buffer_index : UInt64) : ArgumentEncoder
      ArgumentEncoder.from_native(self.send("newArgumentEncoderWithBufferIndex:", Pointer(Void), buffer_index), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, buffer_index})
    end

    # -[MTLFunction newArgumentEncoderWithBufferIndex:reflection:]
    def new_argument_encoder_with_buffer_index_reflection(buffer_index : UInt64, reflection : Pointer(Pointer(Void))) : ArgumentEncoder
      ArgumentEncoder.from_native(self.send("newArgumentEncoderWithBufferIndex:reflection:", Pointer(Void), buffer_index, reflection), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, buffer_index, reflection})
    end

    # -[MTLFunction label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunction setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLFunction device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunction functionType]
    def function_type : FunctionType
      FunctionType.new(self.send("functionType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunction patchType]
    def patch_type : PatchType
      PatchType.new(self.send("patchType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunction patchControlPointCount]
    def patch_control_point_count : Int64
      self.send("patchControlPointCount", Int64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunction vertexAttributes]
    def vertex_attributes : NativeArray(VertexAttribute) | Nil
      NativeArray(VertexAttribute).from_native(self.send("vertexAttributes", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunction stageInputAttributes]
    def stage_input_attributes : NativeArray(Attribute) | Nil
      NativeArray(Attribute).from_native(self.send("stageInputAttributes", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunction name]
    def name : String
      Object.read_string(self.send("name", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunction functionConstantsDictionary]
    def function_constants_dictionary : NativeDictionary(String, FunctionConstant)
      NativeDictionary(String, FunctionConstant).from_native(self.send("functionConstantsDictionary", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunction options]
    def options : FunctionOptions
      FunctionOptions.new(self.send("options", UInt64))
    ensure
      Metal.keep_alive({self})
    end
  end

  class CompileOptions < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLCompileOptions"), owned: true)
    end

    # -[MTLCompileOptions preprocessorMacros]
    def preprocessor_macros : NativeDictionary(String, Object) | Nil
      NativeDictionary(String, Object).from_native(self.send("preprocessorMacros", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCompileOptions setPreprocessorMacros:]
    def preprocessor_macros=(preprocessor_macros : NativeDictionary(String, Object) | Nil) : Nil
      self.send("setPreprocessorMacros:", Void, (preprocessor_macros ? preprocessor_macros.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, preprocessor_macros})
    end

    # -[MTLCompileOptions fastMathEnabled]
    def fast_math_enabled : Bool
      self.send("fastMathEnabled", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCompileOptions setFastMathEnabled:]
    def fast_math_enabled=(fast_math_enabled : Bool) : Nil
      self.send("setFastMathEnabled:", Void, fast_math_enabled)
    ensure
      Metal.keep_alive({self, fast_math_enabled})
    end

    # -[MTLCompileOptions mathMode]
    def math_mode : MathMode
      MathMode.new(self.send("mathMode", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCompileOptions setMathMode:]
    def math_mode=(math_mode : MathMode) : Nil
      self.send("setMathMode:", Void, math_mode.value)
    ensure
      Metal.keep_alive({self, math_mode})
    end

    # -[MTLCompileOptions mathFloatingPointFunctions]
    def math_floating_point_functions : MathFloatingPointFunctions
      MathFloatingPointFunctions.new(self.send("mathFloatingPointFunctions", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCompileOptions setMathFloatingPointFunctions:]
    def math_floating_point_functions=(math_floating_point_functions : MathFloatingPointFunctions) : Nil
      self.send("setMathFloatingPointFunctions:", Void, math_floating_point_functions.value)
    ensure
      Metal.keep_alive({self, math_floating_point_functions})
    end

    # -[MTLCompileOptions languageVersion]
    def language_version : LanguageVersion
      LanguageVersion.new(self.send("languageVersion", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCompileOptions setLanguageVersion:]
    def language_version=(language_version : LanguageVersion) : Nil
      self.send("setLanguageVersion:", Void, language_version.value)
    ensure
      Metal.keep_alive({self, language_version})
    end

    # -[MTLCompileOptions libraryType]
    def library_type : LibraryType
      LibraryType.new(self.send("libraryType", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCompileOptions setLibraryType:]
    def library_type=(library_type : LibraryType) : Nil
      self.send("setLibraryType:", Void, library_type.value)
    ensure
      Metal.keep_alive({self, library_type})
    end

    # -[MTLCompileOptions installName]
    def install_name : String | Nil
      Object.read_string(self.send("installName", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCompileOptions setInstallName:]
    def install_name=(install_name : String | Nil) : Nil
      self.send("setInstallName:", Void, Object.string_handle(install_name))
    ensure
      Metal.keep_alive({self, install_name})
    end

    # -[MTLCompileOptions libraries]
    def libraries : NativeArray(DynamicLibrary) | Nil
      NativeArray(DynamicLibrary).from_native(self.send("libraries", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCompileOptions setLibraries:]
    def libraries=(libraries : NativeArray(DynamicLibrary) | Nil) : Nil
      self.send("setLibraries:", Void, (libraries ? libraries.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, libraries})
    end

    # -[MTLCompileOptions preserveInvariance]
    def preserve_invariance : Bool
      self.send("preserveInvariance", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCompileOptions setPreserveInvariance:]
    def preserve_invariance=(preserve_invariance : Bool) : Nil
      self.send("setPreserveInvariance:", Void, preserve_invariance)
    ensure
      Metal.keep_alive({self, preserve_invariance})
    end

    # -[MTLCompileOptions optimizationLevel]
    def optimization_level : LibraryOptimizationLevel
      LibraryOptimizationLevel.new(self.send("optimizationLevel", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCompileOptions setOptimizationLevel:]
    def optimization_level=(optimization_level : LibraryOptimizationLevel) : Nil
      self.send("setOptimizationLevel:", Void, optimization_level.value)
    ensure
      Metal.keep_alive({self, optimization_level})
    end

    # -[MTLCompileOptions compileSymbolVisibility]
    def compile_symbol_visibility : CompileSymbolVisibility
      CompileSymbolVisibility.new(self.send("compileSymbolVisibility", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCompileOptions setCompileSymbolVisibility:]
    def compile_symbol_visibility=(compile_symbol_visibility : CompileSymbolVisibility) : Nil
      self.send("setCompileSymbolVisibility:", Void, compile_symbol_visibility.value)
    ensure
      Metal.keep_alive({self, compile_symbol_visibility})
    end

    # -[MTLCompileOptions allowReferencingUndefinedSymbols]
    def allow_referencing_undefined_symbols : Bool
      self.send("allowReferencingUndefinedSymbols", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCompileOptions setAllowReferencingUndefinedSymbols:]
    def allow_referencing_undefined_symbols=(allow_referencing_undefined_symbols : Bool) : Nil
      self.send("setAllowReferencingUndefinedSymbols:", Void, allow_referencing_undefined_symbols)
    ensure
      Metal.keep_alive({self, allow_referencing_undefined_symbols})
    end

    # -[MTLCompileOptions maxTotalThreadsPerThreadgroup]
    def max_total_threads_per_threadgroup : UInt64
      self.send("maxTotalThreadsPerThreadgroup", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCompileOptions setMaxTotalThreadsPerThreadgroup:]
    def max_total_threads_per_threadgroup=(max_total_threads_per_threadgroup : UInt64) : Nil
      self.send("setMaxTotalThreadsPerThreadgroup:", Void, max_total_threads_per_threadgroup)
    ensure
      Metal.keep_alive({self, max_total_threads_per_threadgroup})
    end

    # -[MTLCompileOptions requiredThreadsPerThreadgroup]
    def required_threads_per_threadgroup : LibMetal::Size
      self.send("requiredThreadsPerThreadgroup", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCompileOptions setRequiredThreadsPerThreadgroup:]
    def required_threads_per_threadgroup=(required_threads_per_threadgroup : LibMetal::Size) : Nil
      self.send("setRequiredThreadsPerThreadgroup:", Void, required_threads_per_threadgroup)
    ensure
      Metal.keep_alive({self, required_threads_per_threadgroup})
    end

    # -[MTLCompileOptions enableLogging]
    def enable_logging : Bool
      self.send("enableLogging", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCompileOptions setEnableLogging:]
    def enable_logging=(enable_logging : Bool) : Nil
      self.send("setEnableLogging:", Void, enable_logging)
    ensure
      Metal.keep_alive({self, enable_logging})
    end
  end

  class FunctionReflection < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLFunctionReflection"), owned: true)
    end

    # -[MTLFunctionReflection bindings]
    def bindings : NativeArray(Binding)
      NativeArray(Binding).from_native(self.send("bindings", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionReflection userAnnotation]
    def user_annotation : String | Nil
      Object.read_string(self.send("userAnnotation", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end
  end

  class Library < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLLibrary newFunctionWithName:]
    def new_function_with_name(function_name : String) : Function | Nil
      Function.from_native(self.send("newFunctionWithName:", Pointer(Void), Object.string_handle(function_name)), owned: true)
    ensure
      Metal.keep_alive({self, function_name})
    end

    # -[MTLLibrary newFunctionWithName:constantValues:error:]
    def new_function_with_name_constant_values_error(name : String, constant_values : FunctionConstantValues, error : ObjectPointer(NativeError)) : Function | Nil
      Function.from_native(self.send("newFunctionWithName:constantValues:error:", Pointer(Void), Object.string_handle(name), constant_values.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, name, constant_values, error})
    end

    # -[MTLLibrary newFunctionWithName:constantValues:completionHandler:]
    def new_function_with_name_constant_values_completion_handler(name : String, constant_values : FunctionConstantValues, completion_handler : Block0 | Nil) : Nil
      self.send("newFunctionWithName:constantValues:completionHandler:", Void, Object.string_handle(name), constant_values.to_unsafe, (completion_handler ? completion_handler.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, name, constant_values, completion_handler})
    end

    # -[MTLLibrary reflectionForFunctionWithName:]
    def reflection_for_function_with_name(function_name : String) : FunctionReflection | Nil
      FunctionReflection.from_native(self.send("reflectionForFunctionWithName:", Pointer(Void), Object.string_handle(function_name)), owned: false)
    ensure
      Metal.keep_alive({self, function_name})
    end

    # -[MTLLibrary newFunctionWithDescriptor:completionHandler:]
    def new_function_with_descriptor_completion_handler(descriptor : FunctionDescriptor, completion_handler : Block0 | Nil) : Nil
      self.send("newFunctionWithDescriptor:completionHandler:", Void, descriptor.to_unsafe, (completion_handler ? completion_handler.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, descriptor, completion_handler})
    end

    # -[MTLLibrary newFunctionWithDescriptor:error:]
    def new_function_with_descriptor_error(descriptor : FunctionDescriptor, error : ObjectPointer(NativeError)) : Function | Nil
      Function.from_native(self.send("newFunctionWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLLibrary newIntersectionFunctionWithDescriptor:completionHandler:]
    def new_intersection_function_with_descriptor_completion_handler(descriptor : IntersectionFunctionDescriptor, completion_handler : Block0 | Nil) : Nil
      self.send("newIntersectionFunctionWithDescriptor:completionHandler:", Void, descriptor.to_unsafe, (completion_handler ? completion_handler.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, descriptor, completion_handler})
    end

    # -[MTLLibrary newIntersectionFunctionWithDescriptor:error:]
    def new_intersection_function_with_descriptor_error(descriptor : IntersectionFunctionDescriptor, error : ObjectPointer(NativeError)) : Function | Nil
      Function.from_native(self.send("newIntersectionFunctionWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLLibrary label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLLibrary setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLLibrary device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLLibrary functionNames]
    def function_names : NativeArray(String)
      NativeArray(String).from_native(self.send("functionNames", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLLibrary type]
    def type_ : LibraryType
      LibraryType.new(self.send("type", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLLibrary installName]
    def install_name : String | Nil
      Object.read_string(self.send("installName", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end
  end

  class Counter < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLCounter name]
    def name : String
      Object.read_string(self.send("name", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end
  end

  class CounterSet < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLCounterSet name]
    def name : String
      Object.read_string(self.send("name", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCounterSet counters]
    def counters : NativeArray(Counter)
      NativeArray(Counter).from_native(self.send("counters", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end
  end

  class CounterSampleBufferDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLCounterSampleBufferDescriptor"), owned: true)
    end

    # -[MTLCounterSampleBufferDescriptor counterSet]
    def counter_set : CounterSet | Nil
      CounterSet.from_native(self.send("counterSet", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCounterSampleBufferDescriptor setCounterSet:]
    def counter_set=(counter_set : CounterSet | Nil) : Nil
      self.send("setCounterSet:", Void, (counter_set ? counter_set.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, counter_set})
    end

    # -[MTLCounterSampleBufferDescriptor label]
    def label : String
      Object.read_string(self.send("label", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCounterSampleBufferDescriptor setLabel:]
    def label=(label : String) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLCounterSampleBufferDescriptor storageMode]
    def storage_mode : StorageMode
      StorageMode.new(self.send("storageMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCounterSampleBufferDescriptor setStorageMode:]
    def storage_mode=(storage_mode : StorageMode) : Nil
      self.send("setStorageMode:", Void, storage_mode.value)
    ensure
      Metal.keep_alive({self, storage_mode})
    end

    # -[MTLCounterSampleBufferDescriptor sampleCount]
    def sample_count : UInt64
      self.send("sampleCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCounterSampleBufferDescriptor setSampleCount:]
    def sample_count=(sample_count : UInt64) : Nil
      self.send("setSampleCount:", Void, sample_count)
    ensure
      Metal.keep_alive({self, sample_count})
    end
  end

  class CounterSampleBuffer < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLCounterSampleBuffer resolveCounterRange:]
    def resolve_counter_range(range : LibMetal::Range) : NativeData | Nil
      NativeData.from_native(self.send("resolveCounterRange:", Pointer(Void), range), owned: false)
    ensure
      Metal.keep_alive({self, range})
    end

    # -[MTLCounterSampleBuffer device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCounterSampleBuffer label]
    def label : String
      Object.read_string(self.send("label", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCounterSampleBuffer sampleCount]
    def sample_count : UInt64
      self.send("sampleCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class Metal4CompilerTask < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTL4CompilerTask waitUntilCompleted]
    def wait_until_completed : Nil
      self.send("waitUntilCompleted", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CompilerTask compiler]
    def compiler : Metal4Compiler
      Metal4Compiler.from_native(self.send("compiler", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CompilerTask status]
    def status : Metal4CompilerTaskStatus
      Metal4CompilerTaskStatus.new(self.send("status", Int64))
    ensure
      Metal.keep_alive({self})
    end
  end

  class Metal4CompilerDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4CompilerDescriptor"), owned: true)
    end

    # -[MTL4CompilerDescriptor label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CompilerDescriptor setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTL4CompilerDescriptor pipelineDataSetSerializer]
    def pipeline_data_set_serializer : Metal4PipelineDataSetSerializer | Nil
      Metal4PipelineDataSetSerializer.from_native(self.send("pipelineDataSetSerializer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CompilerDescriptor setPipelineDataSetSerializer:]
    def pipeline_data_set_serializer=(pipeline_data_set_serializer : Metal4PipelineDataSetSerializer | Nil) : Nil
      self.send("setPipelineDataSetSerializer:", Void, (pipeline_data_set_serializer ? pipeline_data_set_serializer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, pipeline_data_set_serializer})
    end
  end

  class Metal4CompilerTaskOptions < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4CompilerTaskOptions"), owned: true)
    end

    # -[MTL4CompilerTaskOptions lookupArchives]
    def lookup_archives : NativeArray(Metal4Archive) | Nil
      NativeArray(Metal4Archive).from_native(self.send("lookupArchives", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CompilerTaskOptions setLookupArchives:]
    def lookup_archives=(lookup_archives : NativeArray(Metal4Archive) | Nil) : Nil
      self.send("setLookupArchives:", Void, (lookup_archives ? lookup_archives.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, lookup_archives})
    end
  end

  class Metal4Compiler < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTL4Compiler newLibraryWithDescriptor:error:]
    def new_library_with_descriptor_error(descriptor : Metal4LibraryDescriptor, error : ObjectPointer(NativeError)) : Library | Nil
      Library.from_native(self.send("newLibraryWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTL4Compiler newDynamicLibrary:error:]
    def new_dynamic_library_error(library : Library, error : ObjectPointer(NativeError)) : DynamicLibrary | Nil
      DynamicLibrary.from_native(self.send("newDynamicLibrary:error:", Pointer(Void), library.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, library, error})
    end

    # -[MTL4Compiler newDynamicLibraryWithURL:error:]
    def new_dynamic_library_with_url_error(url : URL, error : ObjectPointer(NativeError)) : DynamicLibrary | Nil
      DynamicLibrary.from_native(self.send("newDynamicLibraryWithURL:error:", Pointer(Void), url.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, url, error})
    end

    # -[MTL4Compiler newComputePipelineStateWithDescriptor:compilerTaskOptions:error:]
    def new_compute_pipeline_state_with_descriptor_compiler_task_options_error(descriptor : Metal4ComputePipelineDescriptor, compiler_task_options : Metal4CompilerTaskOptions | Nil, error : ObjectPointer(NativeError)) : ComputePipelineState | Nil
      ComputePipelineState.from_native(self.send("newComputePipelineStateWithDescriptor:compilerTaskOptions:error:", Pointer(Void), descriptor.to_unsafe, (compiler_task_options ? compiler_task_options.to_unsafe : Pointer(Void).null), error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, compiler_task_options, error})
    end

    # -[MTL4Compiler newComputePipelineStateWithDescriptor:dynamicLinkingDescriptor:compilerTaskOptions:error:]
    def new_compute_pipeline_state_with_descriptor_dynamic_linking_descriptor_compiler_task_options_error(descriptor : Metal4ComputePipelineDescriptor, dynamic_linking_descriptor : Metal4PipelineStageDynamicLinkingDescriptor | Nil, compiler_task_options : Metal4CompilerTaskOptions | Nil, error : ObjectPointer(NativeError)) : ComputePipelineState | Nil
      ComputePipelineState.from_native(self.send("newComputePipelineStateWithDescriptor:dynamicLinkingDescriptor:compilerTaskOptions:error:", Pointer(Void), descriptor.to_unsafe, (dynamic_linking_descriptor ? dynamic_linking_descriptor.to_unsafe : Pointer(Void).null), (compiler_task_options ? compiler_task_options.to_unsafe : Pointer(Void).null), error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, dynamic_linking_descriptor, compiler_task_options, error})
    end

    # -[MTL4Compiler newRenderPipelineStateWithDescriptor:compilerTaskOptions:error:]
    def new_render_pipeline_state_with_descriptor_compiler_task_options_error(descriptor : Metal4PipelineDescriptor, compiler_task_options : Metal4CompilerTaskOptions | Nil, error : ObjectPointer(NativeError)) : RenderPipelineState | Nil
      RenderPipelineState.from_native(self.send("newRenderPipelineStateWithDescriptor:compilerTaskOptions:error:", Pointer(Void), descriptor.to_unsafe, (compiler_task_options ? compiler_task_options.to_unsafe : Pointer(Void).null), error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, compiler_task_options, error})
    end

    # -[MTL4Compiler newRenderPipelineStateWithDescriptor:dynamicLinkingDescriptor:compilerTaskOptions:error:]
    def new_render_pipeline_state_with_descriptor_dynamic_linking_descriptor_compiler_task_options_error(descriptor : Metal4PipelineDescriptor, dynamic_linking_descriptor : Metal4RenderPipelineDynamicLinkingDescriptor | Nil, compiler_task_options : Metal4CompilerTaskOptions | Nil, error : ObjectPointer(NativeError)) : RenderPipelineState | Nil
      RenderPipelineState.from_native(self.send("newRenderPipelineStateWithDescriptor:dynamicLinkingDescriptor:compilerTaskOptions:error:", Pointer(Void), descriptor.to_unsafe, (dynamic_linking_descriptor ? dynamic_linking_descriptor.to_unsafe : Pointer(Void).null), (compiler_task_options ? compiler_task_options.to_unsafe : Pointer(Void).null), error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, dynamic_linking_descriptor, compiler_task_options, error})
    end

    # -[MTL4Compiler newRenderPipelineStateBySpecializationWithDescriptor:pipeline:error:]
    def new_render_pipeline_state_by_specialization_with_descriptor_pipeline_error(descriptor : Metal4PipelineDescriptor, pipeline : RenderPipelineState, error : ObjectPointer(NativeError)) : RenderPipelineState | Nil
      RenderPipelineState.from_native(self.send("newRenderPipelineStateBySpecializationWithDescriptor:pipeline:error:", Pointer(Void), descriptor.to_unsafe, pipeline.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, pipeline, error})
    end

    # -[MTL4Compiler newBinaryFunctionWithDescriptor:compilerTaskOptions:error:]
    def new_binary_function_with_descriptor_compiler_task_options_error(descriptor : Metal4BinaryFunctionDescriptor, compiler_task_options : Metal4CompilerTaskOptions | Nil, error : ObjectPointer(NativeError)) : Metal4BinaryFunction | Nil
      Metal4BinaryFunction.from_native(self.send("newBinaryFunctionWithDescriptor:compilerTaskOptions:error:", Pointer(Void), descriptor.to_unsafe, (compiler_task_options ? compiler_task_options.to_unsafe : Pointer(Void).null), error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, compiler_task_options, error})
    end

    # -[MTL4Compiler newLibraryWithDescriptor:completionHandler:]
    def new_library_with_descriptor_completion_handler(descriptor : Metal4LibraryDescriptor, completion_handler : Block1) : Metal4CompilerTask
      Metal4CompilerTask.from_native(self.send("newLibraryWithDescriptor:completionHandler:", Pointer(Void), descriptor.to_unsafe, completion_handler.to_unsafe), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, descriptor, completion_handler})
    end

    # -[MTL4Compiler newDynamicLibrary:completionHandler:]
    def new_dynamic_library_completion_handler(library : Library, completion_handler : Block2) : Metal4CompilerTask
      Metal4CompilerTask.from_native(self.send("newDynamicLibrary:completionHandler:", Pointer(Void), library.to_unsafe, completion_handler.to_unsafe), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, library, completion_handler})
    end

    # -[MTL4Compiler newDynamicLibraryWithURL:completionHandler:]
    def new_dynamic_library_with_url_completion_handler(url : URL, completion_handler : Block2) : Metal4CompilerTask
      Metal4CompilerTask.from_native(self.send("newDynamicLibraryWithURL:completionHandler:", Pointer(Void), url.to_unsafe, completion_handler.to_unsafe), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, url, completion_handler})
    end

    # -[MTL4Compiler newComputePipelineStateWithDescriptor:compilerTaskOptions:completionHandler:]
    def new_compute_pipeline_state_with_descriptor_compiler_task_options_completion_handler(descriptor : Metal4ComputePipelineDescriptor, compiler_task_options : Metal4CompilerTaskOptions | Nil, completion_handler : Block3) : Metal4CompilerTask
      Metal4CompilerTask.from_native(self.send("newComputePipelineStateWithDescriptor:compilerTaskOptions:completionHandler:", Pointer(Void), descriptor.to_unsafe, (compiler_task_options ? compiler_task_options.to_unsafe : Pointer(Void).null), completion_handler.to_unsafe), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, descriptor, compiler_task_options, completion_handler})
    end

    # -[MTL4Compiler newComputePipelineStateWithDescriptor:dynamicLinkingDescriptor:compilerTaskOptions:completionHandler:]
    def new_compute_pipeline_state_with_descriptor_dynamic_linking_descriptor_compiler_task_options_completion_handler(descriptor : Metal4ComputePipelineDescriptor, dynamic_linking_descriptor : Metal4PipelineStageDynamicLinkingDescriptor | Nil, compiler_task_options : Metal4CompilerTaskOptions | Nil, completion_handler : Block3) : Metal4CompilerTask
      Metal4CompilerTask.from_native(self.send("newComputePipelineStateWithDescriptor:dynamicLinkingDescriptor:compilerTaskOptions:completionHandler:", Pointer(Void), descriptor.to_unsafe, (dynamic_linking_descriptor ? dynamic_linking_descriptor.to_unsafe : Pointer(Void).null), (compiler_task_options ? compiler_task_options.to_unsafe : Pointer(Void).null), completion_handler.to_unsafe), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, descriptor, dynamic_linking_descriptor, compiler_task_options, completion_handler})
    end

    # -[MTL4Compiler newRenderPipelineStateWithDescriptor:compilerTaskOptions:completionHandler:]
    def new_render_pipeline_state_with_descriptor_compiler_task_options_completion_handler(descriptor : Metal4PipelineDescriptor, compiler_task_options : Metal4CompilerTaskOptions | Nil, completion_handler : Block4) : Metal4CompilerTask
      Metal4CompilerTask.from_native(self.send("newRenderPipelineStateWithDescriptor:compilerTaskOptions:completionHandler:", Pointer(Void), descriptor.to_unsafe, (compiler_task_options ? compiler_task_options.to_unsafe : Pointer(Void).null), completion_handler.to_unsafe), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, descriptor, compiler_task_options, completion_handler})
    end

    # -[MTL4Compiler newRenderPipelineStateWithDescriptor:dynamicLinkingDescriptor:compilerTaskOptions:completionHandler:]
    def new_render_pipeline_state_with_descriptor_dynamic_linking_descriptor_compiler_task_options_completion_handler(descriptor : Metal4PipelineDescriptor, dynamic_linking_descriptor : Metal4RenderPipelineDynamicLinkingDescriptor | Nil, compiler_task_options : Metal4CompilerTaskOptions | Nil, completion_handler : Block4) : Metal4CompilerTask
      Metal4CompilerTask.from_native(self.send("newRenderPipelineStateWithDescriptor:dynamicLinkingDescriptor:compilerTaskOptions:completionHandler:", Pointer(Void), descriptor.to_unsafe, (dynamic_linking_descriptor ? dynamic_linking_descriptor.to_unsafe : Pointer(Void).null), (compiler_task_options ? compiler_task_options.to_unsafe : Pointer(Void).null), completion_handler.to_unsafe), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, descriptor, dynamic_linking_descriptor, compiler_task_options, completion_handler})
    end

    # -[MTL4Compiler newRenderPipelineStateBySpecializationWithDescriptor:pipeline:completionHandler:]
    def new_render_pipeline_state_by_specialization_with_descriptor_pipeline_completion_handler(descriptor : Metal4PipelineDescriptor, pipeline : RenderPipelineState, completion_handler : Block4) : Metal4CompilerTask
      Metal4CompilerTask.from_native(self.send("newRenderPipelineStateBySpecializationWithDescriptor:pipeline:completionHandler:", Pointer(Void), descriptor.to_unsafe, pipeline.to_unsafe, completion_handler.to_unsafe), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, descriptor, pipeline, completion_handler})
    end

    # -[MTL4Compiler newBinaryFunctionWithDescriptor:compilerTaskOptions:completionHandler:]
    def new_binary_function_with_descriptor_compiler_task_options_completion_handler(descriptor : Metal4BinaryFunctionDescriptor, compiler_task_options : Metal4CompilerTaskOptions | Nil, completion_handler : Block5) : Metal4CompilerTask
      Metal4CompilerTask.from_native(self.send("newBinaryFunctionWithDescriptor:compilerTaskOptions:completionHandler:", Pointer(Void), descriptor.to_unsafe, (compiler_task_options ? compiler_task_options.to_unsafe : Pointer(Void).null), completion_handler.to_unsafe), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, descriptor, compiler_task_options, completion_handler})
    end

    # -[MTL4Compiler newMachineLearningPipelineStateWithDescriptor:error:]
    def new_machine_learning_pipeline_state_with_descriptor_error(descriptor : Metal4MachineLearningPipelineDescriptor, error : ObjectPointer(NativeError)) : Metal4MachineLearningPipelineState | Nil
      Metal4MachineLearningPipelineState.from_native(self.send("newMachineLearningPipelineStateWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTL4Compiler newMachineLearningPipelineStateWithDescriptor:completionHandler:]
    def new_machine_learning_pipeline_state_with_descriptor_completion_handler(descriptor : Metal4MachineLearningPipelineDescriptor, completion_handler : Block6) : Metal4CompilerTask
      Metal4CompilerTask.from_native(self.send("newMachineLearningPipelineStateWithDescriptor:completionHandler:", Pointer(Void), descriptor.to_unsafe, completion_handler.to_unsafe), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, descriptor, completion_handler})
    end

    # -[MTL4Compiler device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4Compiler label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4Compiler pipelineDataSetSerializer]
    def pipeline_data_set_serializer : Metal4PipelineDataSetSerializer | Nil
      Metal4PipelineDataSetSerializer.from_native(self.send("pipelineDataSetSerializer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end
  end

  class Metal4CounterHeapDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4CounterHeapDescriptor"), owned: true)
    end

    # -[MTL4CounterHeapDescriptor type]
    def type_ : Metal4CounterHeapType
      Metal4CounterHeapType.new(self.send("type", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CounterHeapDescriptor setType:]
    def type=(type_ : Metal4CounterHeapType) : Nil
      self.send("setType:", Void, type_.value)
    ensure
      Metal.keep_alive({self, type_})
    end

    # -[MTL4CounterHeapDescriptor count]
    def count : UInt64
      self.send("count", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CounterHeapDescriptor setCount:]
    def count=(count : UInt64) : Nil
      self.send("setCount:", Void, count)
    ensure
      Metal.keep_alive({self, count})
    end
  end

  class Metal4CounterHeap < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTL4CounterHeap resolveCounterRange:]
    def resolve_counter_range(range : LibMetal::Range) : NativeData | Nil
      NativeData.from_native(self.send("resolveCounterRange:", Pointer(Void), range), owned: false)
    ensure
      Metal.keep_alive({self, range})
    end

    # -[MTL4CounterHeap invalidateCounterRange:]
    def invalidate_counter_range(range : LibMetal::Range) : Nil
      self.send("invalidateCounterRange:", Void, range)
    ensure
      Metal.keep_alive({self, range})
    end

    # -[MTL4CounterHeap label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CounterHeap setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTL4CounterHeap count]
    def count : UInt64
      self.send("count", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CounterHeap type]
    def type_ : Metal4CounterHeapType
      Metal4CounterHeapType.new(self.send("type", Int64))
    ensure
      Metal.keep_alive({self})
    end
  end

  class ArgumentDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLArgumentDescriptor"), owned: true)
    end

    # +[MTLArgumentDescriptor argumentDescriptor]
    def self.argument_descriptor : ArgumentDescriptor
      ArgumentDescriptor.from_native(Object.new(LibMetal.get_class("MTLArgumentDescriptor")).send("argumentDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLArgumentDescriptor dataType]
    def data_type : DataType
      DataType.new(self.send("dataType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgumentDescriptor setDataType:]
    def data_type=(data_type : DataType) : Nil
      self.send("setDataType:", Void, data_type.value)
    ensure
      Metal.keep_alive({self, data_type})
    end

    # -[MTLArgumentDescriptor index]
    def index : UInt64
      self.send("index", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgumentDescriptor setIndex:]
    def index=(index : UInt64) : Nil
      self.send("setIndex:", Void, index)
    ensure
      Metal.keep_alive({self, index})
    end

    # -[MTLArgumentDescriptor arrayLength]
    def array_length : UInt64
      self.send("arrayLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgumentDescriptor setArrayLength:]
    def array_length=(array_length : UInt64) : Nil
      self.send("setArrayLength:", Void, array_length)
    ensure
      Metal.keep_alive({self, array_length})
    end

    # -[MTLArgumentDescriptor access]
    def access : BindingAccess
      BindingAccess.new(self.send("access", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgumentDescriptor setAccess:]
    def access=(access : BindingAccess) : Nil
      self.send("setAccess:", Void, access.value)
    ensure
      Metal.keep_alive({self, access})
    end

    # -[MTLArgumentDescriptor textureType]
    def texture_type : TextureType
      TextureType.new(self.send("textureType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgumentDescriptor setTextureType:]
    def texture_type=(texture_type : TextureType) : Nil
      self.send("setTextureType:", Void, texture_type.value)
    ensure
      Metal.keep_alive({self, texture_type})
    end

    # -[MTLArgumentDescriptor constantBlockAlignment]
    def constant_block_alignment : UInt64
      self.send("constantBlockAlignment", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgumentDescriptor setConstantBlockAlignment:]
    def constant_block_alignment=(constant_block_alignment : UInt64) : Nil
      self.send("setConstantBlockAlignment:", Void, constant_block_alignment)
    ensure
      Metal.keep_alive({self, constant_block_alignment})
    end
  end

  class Architecture < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLArchitecture"), owned: true)
    end

    # -[MTLArchitecture name]
    def name : String
      Object.read_string(self.send("name", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end
  end

  class Device < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLDevice newLogStateWithDescriptor:error:]
    def new_log_state_with_descriptor_error(descriptor : LogStateDescriptor, error : ObjectPointer(NativeError)) : LogState | Nil
      LogState.from_native(self.send("newLogStateWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLDevice newCommandQueue]
    def new_command_queue : CommandQueue | Nil
      CommandQueue.from_native(self.send("newCommandQueue", Pointer(Void)), owned: true)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice newCommandQueueWithMaxCommandBufferCount:]
    def new_command_queue_with_max_command_buffer_count(max_command_buffer_count : UInt64) : CommandQueue | Nil
      CommandQueue.from_native(self.send("newCommandQueueWithMaxCommandBufferCount:", Pointer(Void), max_command_buffer_count), owned: true)
    ensure
      Metal.keep_alive({self, max_command_buffer_count})
    end

    # -[MTLDevice newCommandQueueWithDescriptor:]
    def new_command_queue_with_descriptor(descriptor : CommandQueueDescriptor) : CommandQueue | Nil
      CommandQueue.from_native(self.send("newCommandQueueWithDescriptor:", Pointer(Void), descriptor.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLDevice heapTextureSizeAndAlignWithDescriptor:]
    def heap_texture_size_and_align_with_descriptor(desc : TextureDescriptor) : LibMetal::SizeAndAlign
      self.send("heapTextureSizeAndAlignWithDescriptor:", LibMetal::SizeAndAlign, desc.to_unsafe)
    ensure
      Metal.keep_alive({self, desc})
    end

    # -[MTLDevice heapBufferSizeAndAlignWithLength:options:]
    def heap_buffer_size_and_align_with_length_options(length : UInt64, options : ResourceOptions) : LibMetal::SizeAndAlign
      self.send("heapBufferSizeAndAlignWithLength:options:", LibMetal::SizeAndAlign, length, options.value)
    ensure
      Metal.keep_alive({self, length, options})
    end

    # -[MTLDevice newHeapWithDescriptor:]
    def new_heap_with_descriptor(descriptor : HeapDescriptor) : Heap | Nil
      Heap.from_native(self.send("newHeapWithDescriptor:", Pointer(Void), descriptor.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLDevice newBufferWithLength:options:]
    def new_buffer_with_length_options(length : UInt64, options : ResourceOptions) : Buffer | Nil
      Buffer.from_native(self.send("newBufferWithLength:options:", Pointer(Void), length, options.value), owned: true)
    ensure
      Metal.keep_alive({self, length, options})
    end

    # -[MTLDevice newBufferWithBytes:length:options:]
    def new_buffer_with_bytes_length_options(pointer : Pointer(Void), length : UInt64, options : ResourceOptions) : Buffer | Nil
      Buffer.from_native(self.send("newBufferWithBytes:length:options:", Pointer(Void), pointer, length, options.value), owned: true)
    ensure
      Metal.keep_alive({self, pointer, length, options})
    end

    # -[MTLDevice newBufferWithBytesNoCopy:length:options:deallocator:]
    def new_buffer_with_bytes_no_copy_length_options_deallocator(pointer : Pointer(Void), length : UInt64, options : ResourceOptions, deallocator : Block7 | Nil) : Buffer | Nil
      Buffer.from_native(self.send("newBufferWithBytesNoCopy:length:options:deallocator:", Pointer(Void), pointer, length, options.value, (deallocator ? deallocator.to_unsafe : Pointer(Void).null)), owned: true)
    ensure
      Metal.keep_alive({self, pointer, length, options, deallocator})
    end

    # -[MTLDevice newDepthStencilStateWithDescriptor:]
    def new_depth_stencil_state_with_descriptor(descriptor : DepthStencilDescriptor) : DepthStencilState | Nil
      DepthStencilState.from_native(self.send("newDepthStencilStateWithDescriptor:", Pointer(Void), descriptor.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLDevice newTextureWithDescriptor:]
    def new_texture_with_descriptor(descriptor : TextureDescriptor) : Texture | Nil
      Texture.from_native(self.send("newTextureWithDescriptor:", Pointer(Void), descriptor.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLDevice newTextureWithDescriptor:iosurface:plane:]
    def new_texture_with_descriptor_iosurface_plane(descriptor : TextureDescriptor, iosurface : IOSurface, plane : UInt64) : Texture | Nil
      Texture.from_native(self.send("newTextureWithDescriptor:iosurface:plane:", Pointer(Void), descriptor.to_unsafe, iosurface.to_unsafe, plane), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, iosurface, plane})
    end

    # -[MTLDevice newSharedTextureWithDescriptor:]
    def new_shared_texture_with_descriptor(descriptor : TextureDescriptor) : Texture | Nil
      Texture.from_native(self.send("newSharedTextureWithDescriptor:", Pointer(Void), descriptor.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLDevice newSharedTextureWithHandle:]
    def new_shared_texture_with_handle(shared_handle : SharedTextureHandle) : Texture | Nil
      Texture.from_native(self.send("newSharedTextureWithHandle:", Pointer(Void), shared_handle.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, shared_handle})
    end

    # -[MTLDevice newSamplerStateWithDescriptor:]
    def new_sampler_state_with_descriptor(descriptor : SamplerDescriptor) : SamplerState | Nil
      SamplerState.from_native(self.send("newSamplerStateWithDescriptor:", Pointer(Void), descriptor.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLDevice newDefaultLibrary]
    def new_default_library : Library | Nil
      Library.from_native(self.send("newDefaultLibrary", Pointer(Void)), owned: true)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice newDefaultLibraryWithBundle:error:]
    def new_default_library_with_bundle_error(bundle : Bundle, error : ObjectPointer(NativeError)) : Library | Nil
      Library.from_native(self.send("newDefaultLibraryWithBundle:error:", Pointer(Void), bundle.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, bundle, error})
    end

    # -[MTLDevice newLibraryWithFile:error:]
    def new_library_with_file_error(filepath : String, error : ObjectPointer(NativeError)) : Library | Nil
      Library.from_native(self.send("newLibraryWithFile:error:", Pointer(Void), Object.string_handle(filepath), error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, filepath, error})
    end

    # -[MTLDevice newLibraryWithURL:error:]
    def new_library_with_url_error(url : URL, error : ObjectPointer(NativeError)) : Library | Nil
      Library.from_native(self.send("newLibraryWithURL:error:", Pointer(Void), url.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, url, error})
    end

    # -[MTLDevice newLibraryWithData:error:]
    def new_library_with_data_error(data : DispatchData, error : ObjectPointer(NativeError)) : Library | Nil
      Library.from_native(self.send("newLibraryWithData:error:", Pointer(Void), data.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, data, error})
    end

    # -[MTLDevice newLibraryWithSource:options:error:]
    def new_library_with_source_options_error(source : String, options : CompileOptions | Nil, error : ObjectPointer(NativeError)) : Library | Nil
      Library.from_native(self.send("newLibraryWithSource:options:error:", Pointer(Void), Object.string_handle(source), (options ? options.to_unsafe : Pointer(Void).null), error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, source, options, error})
    end

    # -[MTLDevice newLibraryWithSource:options:completionHandler:]
    def new_library_with_source_options_completion_handler(source : String, options : CompileOptions | Nil, completion_handler : Block1) : Nil
      self.send("newLibraryWithSource:options:completionHandler:", Void, Object.string_handle(source), (options ? options.to_unsafe : Pointer(Void).null), completion_handler.to_unsafe)
    ensure
      Metal.keep_alive({self, source, options, completion_handler})
    end

    # -[MTLDevice newLibraryWithStitchedDescriptor:error:]
    def new_library_with_stitched_descriptor_error(descriptor : StitchedLibraryDescriptor, error : ObjectPointer(NativeError)) : Library | Nil
      Library.from_native(self.send("newLibraryWithStitchedDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLDevice newLibraryWithStitchedDescriptor:completionHandler:]
    def new_library_with_stitched_descriptor_completion_handler(descriptor : StitchedLibraryDescriptor, completion_handler : Block1) : Nil
      self.send("newLibraryWithStitchedDescriptor:completionHandler:", Void, descriptor.to_unsafe, completion_handler.to_unsafe)
    ensure
      Metal.keep_alive({self, descriptor, completion_handler})
    end

    # -[MTLDevice newRenderPipelineStateWithDescriptor:error:]
    def new_render_pipeline_state_with_descriptor_error(descriptor : RenderPipelineDescriptor, error : ObjectPointer(NativeError)) : RenderPipelineState | Nil
      RenderPipelineState.from_native(self.send("newRenderPipelineStateWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLDevice newRenderPipelineStateWithDescriptor:options:reflection:error:]
    def new_render_pipeline_state_with_descriptor_options_reflection_error(descriptor : RenderPipelineDescriptor, options : PipelineOption, reflection : Pointer(Pointer(Void)), error : ObjectPointer(NativeError)) : RenderPipelineState | Nil
      RenderPipelineState.from_native(self.send("newRenderPipelineStateWithDescriptor:options:reflection:error:", Pointer(Void), descriptor.to_unsafe, options.value, reflection, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, options, reflection, error})
    end

    # -[MTLDevice newRenderPipelineStateWithDescriptor:completionHandler:]
    def new_render_pipeline_state_with_descriptor_completion_handler(descriptor : RenderPipelineDescriptor, completion_handler : Block4) : Nil
      self.send("newRenderPipelineStateWithDescriptor:completionHandler:", Void, descriptor.to_unsafe, completion_handler.to_unsafe)
    ensure
      Metal.keep_alive({self, descriptor, completion_handler})
    end

    # -[MTLDevice newRenderPipelineStateWithDescriptor:options:completionHandler:]
    def new_render_pipeline_state_with_descriptor_options_completion_handler(descriptor : RenderPipelineDescriptor, options : PipelineOption, completion_handler : Block8) : Nil
      self.send("newRenderPipelineStateWithDescriptor:options:completionHandler:", Void, descriptor.to_unsafe, options.value, completion_handler.to_unsafe)
    ensure
      Metal.keep_alive({self, descriptor, options, completion_handler})
    end

    # -[MTLDevice newComputePipelineStateWithFunction:error:]
    def new_compute_pipeline_state_with_function_error(compute_function : Function, error : ObjectPointer(NativeError)) : ComputePipelineState | Nil
      ComputePipelineState.from_native(self.send("newComputePipelineStateWithFunction:error:", Pointer(Void), compute_function.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, compute_function, error})
    end

    # -[MTLDevice newComputePipelineStateWithFunction:options:reflection:error:]
    def new_compute_pipeline_state_with_function_options_reflection_error(compute_function : Function, options : PipelineOption, reflection : Pointer(Pointer(Void)), error : ObjectPointer(NativeError)) : ComputePipelineState | Nil
      ComputePipelineState.from_native(self.send("newComputePipelineStateWithFunction:options:reflection:error:", Pointer(Void), compute_function.to_unsafe, options.value, reflection, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, compute_function, options, reflection, error})
    end

    # -[MTLDevice newComputePipelineStateWithFunction:completionHandler:]
    def new_compute_pipeline_state_with_function_completion_handler(compute_function : Function, completion_handler : Block3) : Nil
      self.send("newComputePipelineStateWithFunction:completionHandler:", Void, compute_function.to_unsafe, completion_handler.to_unsafe)
    ensure
      Metal.keep_alive({self, compute_function, completion_handler})
    end

    # -[MTLDevice newComputePipelineStateWithFunction:options:completionHandler:]
    def new_compute_pipeline_state_with_function_options_completion_handler(compute_function : Function, options : PipelineOption, completion_handler : Block9) : Nil
      self.send("newComputePipelineStateWithFunction:options:completionHandler:", Void, compute_function.to_unsafe, options.value, completion_handler.to_unsafe)
    ensure
      Metal.keep_alive({self, compute_function, options, completion_handler})
    end

    # -[MTLDevice newComputePipelineStateWithDescriptor:options:reflection:error:]
    def new_compute_pipeline_state_with_descriptor_options_reflection_error(descriptor : ComputePipelineDescriptor, options : PipelineOption, reflection : Pointer(Pointer(Void)), error : ObjectPointer(NativeError)) : ComputePipelineState | Nil
      ComputePipelineState.from_native(self.send("newComputePipelineStateWithDescriptor:options:reflection:error:", Pointer(Void), descriptor.to_unsafe, options.value, reflection, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, options, reflection, error})
    end

    # -[MTLDevice newComputePipelineStateWithDescriptor:options:completionHandler:]
    def new_compute_pipeline_state_with_descriptor_options_completion_handler(descriptor : ComputePipelineDescriptor, options : PipelineOption, completion_handler : Block9) : Nil
      self.send("newComputePipelineStateWithDescriptor:options:completionHandler:", Void, descriptor.to_unsafe, options.value, completion_handler.to_unsafe)
    ensure
      Metal.keep_alive({self, descriptor, options, completion_handler})
    end

    # -[MTLDevice newFence]
    def new_fence : Fence | Nil
      Fence.from_native(self.send("newFence", Pointer(Void)), owned: true)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice supportsFeatureSet:]
    def supports_feature_set(feature_set : FeatureSet) : Bool
      self.send("supportsFeatureSet:", Bool, feature_set.value)
    ensure
      Metal.keep_alive({self, feature_set})
    end

    # -[MTLDevice supportsFamily:]
    def supports_family(gpu_family : GPUFamily) : Bool
      self.send("supportsFamily:", Bool, gpu_family.value)
    ensure
      Metal.keep_alive({self, gpu_family})
    end

    # -[MTLDevice supportsTextureSampleCount:]
    def supports_texture_sample_count(sample_count : UInt64) : Bool
      self.send("supportsTextureSampleCount:", Bool, sample_count)
    ensure
      Metal.keep_alive({self, sample_count})
    end

    # -[MTLDevice minimumLinearTextureAlignmentForPixelFormat:]
    def minimum_linear_texture_alignment_for_pixel_format(format : PixelFormat) : UInt64
      self.send("minimumLinearTextureAlignmentForPixelFormat:", UInt64, format.value)
    ensure
      Metal.keep_alive({self, format})
    end

    # -[MTLDevice minimumTextureBufferAlignmentForPixelFormat:]
    def minimum_texture_buffer_alignment_for_pixel_format(format : PixelFormat) : UInt64
      self.send("minimumTextureBufferAlignmentForPixelFormat:", UInt64, format.value)
    ensure
      Metal.keep_alive({self, format})
    end

    # -[MTLDevice newRenderPipelineStateWithTileDescriptor:options:reflection:error:]
    def new_render_pipeline_state_with_tile_descriptor_options_reflection_error(descriptor : TileRenderPipelineDescriptor, options : PipelineOption, reflection : Pointer(Pointer(Void)), error : ObjectPointer(NativeError)) : RenderPipelineState | Nil
      RenderPipelineState.from_native(self.send("newRenderPipelineStateWithTileDescriptor:options:reflection:error:", Pointer(Void), descriptor.to_unsafe, options.value, reflection, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, options, reflection, error})
    end

    # -[MTLDevice newRenderPipelineStateWithTileDescriptor:options:completionHandler:]
    def new_render_pipeline_state_with_tile_descriptor_options_completion_handler(descriptor : TileRenderPipelineDescriptor, options : PipelineOption, completion_handler : Block8) : Nil
      self.send("newRenderPipelineStateWithTileDescriptor:options:completionHandler:", Void, descriptor.to_unsafe, options.value, completion_handler.to_unsafe)
    ensure
      Metal.keep_alive({self, descriptor, options, completion_handler})
    end

    # -[MTLDevice newRenderPipelineStateWithMeshDescriptor:options:reflection:error:]
    def new_render_pipeline_state_with_mesh_descriptor_options_reflection_error(descriptor : MeshRenderPipelineDescriptor, options : PipelineOption, reflection : Pointer(Pointer(Void)), error : ObjectPointer(NativeError)) : RenderPipelineState | Nil
      RenderPipelineState.from_native(self.send("newRenderPipelineStateWithMeshDescriptor:options:reflection:error:", Pointer(Void), descriptor.to_unsafe, options.value, reflection, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, options, reflection, error})
    end

    # -[MTLDevice newRenderPipelineStateWithMeshDescriptor:options:completionHandler:]
    def new_render_pipeline_state_with_mesh_descriptor_options_completion_handler(descriptor : MeshRenderPipelineDescriptor, options : PipelineOption, completion_handler : Block8) : Nil
      self.send("newRenderPipelineStateWithMeshDescriptor:options:completionHandler:", Void, descriptor.to_unsafe, options.value, completion_handler.to_unsafe)
    ensure
      Metal.keep_alive({self, descriptor, options, completion_handler})
    end

    # -[MTLDevice getDefaultSamplePositions:count:]
    def get_default_sample_positions_count(positions : Pointer(LibMetal::SamplePosition), count : UInt64) : Nil
      self.send("getDefaultSamplePositions:count:", Void, positions, count)
    ensure
      Metal.keep_alive({self, positions, count})
    end

    # -[MTLDevice newArgumentEncoderWithArguments:]
    def new_argument_encoder_with_arguments(arguments : NativeArray(ArgumentDescriptor)) : ArgumentEncoder | Nil
      ArgumentEncoder.from_native(self.send("newArgumentEncoderWithArguments:", Pointer(Void), arguments.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, arguments})
    end

    # -[MTLDevice supportsRasterizationRateMapWithLayerCount:]
    def supports_rasterization_rate_map_with_layer_count(layer_count : UInt64) : Bool
      self.send("supportsRasterizationRateMapWithLayerCount:", Bool, layer_count)
    ensure
      Metal.keep_alive({self, layer_count})
    end

    # -[MTLDevice newRasterizationRateMapWithDescriptor:]
    def new_rasterization_rate_map_with_descriptor(descriptor : RasterizationRateMapDescriptor) : RasterizationRateMap | Nil
      RasterizationRateMap.from_native(self.send("newRasterizationRateMapWithDescriptor:", Pointer(Void), descriptor.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLDevice newIndirectCommandBufferWithDescriptor:maxCommandCount:options:]
    def new_indirect_command_buffer_with_descriptor_max_command_count_options(descriptor : IndirectCommandBufferDescriptor, max_count : UInt64, options : ResourceOptions) : IndirectCommandBuffer | Nil
      IndirectCommandBuffer.from_native(self.send("newIndirectCommandBufferWithDescriptor:maxCommandCount:options:", Pointer(Void), descriptor.to_unsafe, max_count, options.value), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, max_count, options})
    end

    # -[MTLDevice newEvent]
    def new_event : Event | Nil
      Event.from_native(self.send("newEvent", Pointer(Void)), owned: true)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice newSharedEvent]
    def new_shared_event : SharedEvent | Nil
      SharedEvent.from_native(self.send("newSharedEvent", Pointer(Void)), owned: true)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice newSharedEventWithHandle:]
    def new_shared_event_with_handle(shared_event_handle : SharedEventHandle) : SharedEvent | Nil
      SharedEvent.from_native(self.send("newSharedEventWithHandle:", Pointer(Void), shared_event_handle.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, shared_event_handle})
    end

    # -[MTLDevice newIOHandleWithURL:error:]
    def new_io_handle_with_url_error(url : URL, error : ObjectPointer(NativeError)) : IOFileHandle | Nil
      IOFileHandle.from_native(self.send("newIOHandleWithURL:error:", Pointer(Void), url.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, url, error})
    end

    # -[MTLDevice newIOCommandQueueWithDescriptor:error:]
    def new_io_command_queue_with_descriptor_error(descriptor : IOCommandQueueDescriptor, error : ObjectPointer(NativeError)) : IOCommandQueue | Nil
      IOCommandQueue.from_native(self.send("newIOCommandQueueWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLDevice newIOHandleWithURL:compressionMethod:error:]
    def new_io_handle_with_url_compression_method_error(url : URL, compression_method : IOCompressionMethod, error : ObjectPointer(NativeError)) : IOFileHandle | Nil
      IOFileHandle.from_native(self.send("newIOHandleWithURL:compressionMethod:error:", Pointer(Void), url.to_unsafe, compression_method.value, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, url, compression_method, error})
    end

    # -[MTLDevice newIOFileHandleWithURL:error:]
    def new_io_file_handle_with_url_error(url : URL, error : ObjectPointer(NativeError)) : IOFileHandle | Nil
      IOFileHandle.from_native(self.send("newIOFileHandleWithURL:error:", Pointer(Void), url.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, url, error})
    end

    # -[MTLDevice newIOFileHandleWithURL:compressionMethod:error:]
    def new_io_file_handle_with_url_compression_method_error(url : URL, compression_method : IOCompressionMethod, error : ObjectPointer(NativeError)) : IOFileHandle | Nil
      IOFileHandle.from_native(self.send("newIOFileHandleWithURL:compressionMethod:error:", Pointer(Void), url.to_unsafe, compression_method.value, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, url, compression_method, error})
    end

    # -[MTLDevice sparseTileSizeWithTextureType:pixelFormat:sampleCount:]
    def sparse_tile_size_with_texture_type_pixel_format_sample_count(texture_type : TextureType, pixel_format : PixelFormat, sample_count : UInt64) : LibMetal::Size
      self.send("sparseTileSizeWithTextureType:pixelFormat:sampleCount:", LibMetal::Size, texture_type.value, pixel_format.value, sample_count)
    ensure
      Metal.keep_alive({self, texture_type, pixel_format, sample_count})
    end

    # -[MTLDevice convertSparsePixelRegions:toTileRegions:withTileSize:alignmentMode:numRegions:]
    def convert_sparse_pixel_regions_to_tile_regions_with_tile_size_alignment_mode_num_regions(pixel_regions : Pointer(LibMetal::Region), tile_regions : Pointer(LibMetal::Region), tile_size : LibMetal::Size, mode : SparseTextureRegionAlignmentMode, num_regions : UInt64) : Nil
      self.send("convertSparsePixelRegions:toTileRegions:withTileSize:alignmentMode:numRegions:", Void, pixel_regions, tile_regions, tile_size, mode.value, num_regions)
    ensure
      Metal.keep_alive({self, pixel_regions, tile_regions, tile_size, mode, num_regions})
    end

    # -[MTLDevice convertSparseTileRegions:toPixelRegions:withTileSize:numRegions:]
    def convert_sparse_tile_regions_to_pixel_regions_with_tile_size_num_regions(tile_regions : Pointer(LibMetal::Region), pixel_regions : Pointer(LibMetal::Region), tile_size : LibMetal::Size, num_regions : UInt64) : Nil
      self.send("convertSparseTileRegions:toPixelRegions:withTileSize:numRegions:", Void, tile_regions, pixel_regions, tile_size, num_regions)
    ensure
      Metal.keep_alive({self, tile_regions, pixel_regions, tile_size, num_regions})
    end

    # -[MTLDevice sparseTileSizeInBytesForSparsePageSize:]
    def sparse_tile_size_in_bytes_for_sparse_page_size(sparse_page_size : SparsePageSize) : UInt64
      self.send("sparseTileSizeInBytesForSparsePageSize:", UInt64, sparse_page_size.value)
    ensure
      Metal.keep_alive({self, sparse_page_size})
    end

    # -[MTLDevice sparseTileSizeWithTextureType:pixelFormat:sampleCount:sparsePageSize:]
    def sparse_tile_size_with_texture_type_pixel_format_sample_count_sparse_page_size(texture_type : TextureType, pixel_format : PixelFormat, sample_count : UInt64, sparse_page_size : SparsePageSize) : LibMetal::Size
      self.send("sparseTileSizeWithTextureType:pixelFormat:sampleCount:sparsePageSize:", LibMetal::Size, texture_type.value, pixel_format.value, sample_count, sparse_page_size.value)
    ensure
      Metal.keep_alive({self, texture_type, pixel_format, sample_count, sparse_page_size})
    end

    # -[MTLDevice newCounterSampleBufferWithDescriptor:error:]
    def new_counter_sample_buffer_with_descriptor_error(descriptor : CounterSampleBufferDescriptor, error : ObjectPointer(NativeError)) : CounterSampleBuffer | Nil
      CounterSampleBuffer.from_native(self.send("newCounterSampleBufferWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLDevice sampleTimestamps:gpuTimestamp:]
    def sample_timestamps_gpu_timestamp(cpu_timestamp : Pointer(UInt64), gpu_timestamp : Pointer(UInt64)) : Nil
      self.send("sampleTimestamps:gpuTimestamp:", Void, cpu_timestamp, gpu_timestamp)
    ensure
      Metal.keep_alive({self, cpu_timestamp, gpu_timestamp})
    end

    # -[MTLDevice newArgumentEncoderWithBufferBinding:]
    def new_argument_encoder_with_buffer_binding(buffer_binding : BufferBinding) : ArgumentEncoder
      ArgumentEncoder.from_native(self.send("newArgumentEncoderWithBufferBinding:", Pointer(Void), buffer_binding.to_unsafe), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, buffer_binding})
    end

    # -[MTLDevice supportsCounterSampling:]
    def supports_counter_sampling(sampling_point : CounterSamplingPoint) : Bool
      self.send("supportsCounterSampling:", Bool, sampling_point.value)
    ensure
      Metal.keep_alive({self, sampling_point})
    end

    # -[MTLDevice supportsVertexAmplificationCount:]
    def supports_vertex_amplification_count(count : UInt64) : Bool
      self.send("supportsVertexAmplificationCount:", Bool, count)
    ensure
      Metal.keep_alive({self, count})
    end

    # -[MTLDevice newDynamicLibrary:error:]
    def new_dynamic_library_error(library : Library, error : ObjectPointer(NativeError)) : DynamicLibrary | Nil
      DynamicLibrary.from_native(self.send("newDynamicLibrary:error:", Pointer(Void), library.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, library, error})
    end

    # -[MTLDevice newDynamicLibraryWithURL:error:]
    def new_dynamic_library_with_url_error(url : URL, error : ObjectPointer(NativeError)) : DynamicLibrary | Nil
      DynamicLibrary.from_native(self.send("newDynamicLibraryWithURL:error:", Pointer(Void), url.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, url, error})
    end

    # -[MTLDevice newBinaryArchiveWithDescriptor:error:]
    def new_binary_archive_with_descriptor_error(descriptor : BinaryArchiveDescriptor, error : ObjectPointer(NativeError)) : BinaryArchive | Nil
      BinaryArchive.from_native(self.send("newBinaryArchiveWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLDevice accelerationStructureSizesWithDescriptor:]
    def acceleration_structure_sizes_with_descriptor(descriptor : AccelerationStructureDescriptor) : LibMetal::AccelerationStructureSizes
      self.send("accelerationStructureSizesWithDescriptor:", LibMetal::AccelerationStructureSizes, descriptor.to_unsafe)
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLDevice newAccelerationStructureWithSize:]
    def new_acceleration_structure_with_size(size : UInt64) : AccelerationStructure | Nil
      AccelerationStructure.from_native(self.send("newAccelerationStructureWithSize:", Pointer(Void), size), owned: true)
    ensure
      Metal.keep_alive({self, size})
    end

    # -[MTLDevice newAccelerationStructureWithDescriptor:]
    def new_acceleration_structure_with_descriptor(descriptor : AccelerationStructureDescriptor) : AccelerationStructure | Nil
      AccelerationStructure.from_native(self.send("newAccelerationStructureWithDescriptor:", Pointer(Void), descriptor.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLDevice heapAccelerationStructureSizeAndAlignWithSize:]
    def heap_acceleration_structure_size_and_align_with_size(size : UInt64) : LibMetal::SizeAndAlign
      self.send("heapAccelerationStructureSizeAndAlignWithSize:", LibMetal::SizeAndAlign, size)
    ensure
      Metal.keep_alive({self, size})
    end

    # -[MTLDevice heapAccelerationStructureSizeAndAlignWithDescriptor:]
    def heap_acceleration_structure_size_and_align_with_descriptor(descriptor : AccelerationStructureDescriptor) : LibMetal::SizeAndAlign
      self.send("heapAccelerationStructureSizeAndAlignWithDescriptor:", LibMetal::SizeAndAlign, descriptor.to_unsafe)
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLDevice newResidencySetWithDescriptor:error:]
    def new_residency_set_with_descriptor_error(desc : ResidencySetDescriptor, error : ObjectPointer(NativeError)) : ResidencySet | Nil
      ResidencySet.from_native(self.send("newResidencySetWithDescriptor:error:", Pointer(Void), desc.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, desc, error})
    end

    # -[MTLDevice tensorSizeAndAlignWithDescriptor:]
    def tensor_size_and_align_with_descriptor(descriptor : TensorDescriptor) : LibMetal::SizeAndAlign
      self.send("tensorSizeAndAlignWithDescriptor:", LibMetal::SizeAndAlign, descriptor.to_unsafe)
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLDevice newTensorWithDescriptor:error:]
    def new_tensor_with_descriptor_error(descriptor : TensorDescriptor, error : ObjectPointer(NativeError)) : Tensor | Nil
      Tensor.from_native(self.send("newTensorWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLDevice functionHandleWithFunction:]
    def function_handle_with_function(function : Function) : FunctionHandle | Nil
      FunctionHandle.from_native(self.send("functionHandleWithFunction:", Pointer(Void), function.to_unsafe), owned: false)
    ensure
      Metal.keep_alive({self, function})
    end

    # -[MTLDevice newCommandAllocator]
    def new_command_allocator : Metal4CommandAllocator | Nil
      Metal4CommandAllocator.from_native(self.send("newCommandAllocator", Pointer(Void)), owned: true)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice newCommandAllocatorWithDescriptor:error:]
    def new_command_allocator_with_descriptor_error(descriptor : Metal4CommandAllocatorDescriptor, error : ObjectPointer(NativeError)) : Metal4CommandAllocator | Nil
      Metal4CommandAllocator.from_native(self.send("newCommandAllocatorWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLDevice newMTL4CommandQueue]
    def new_mtl4_command_queue : Metal4CommandQueue | Nil
      Metal4CommandQueue.from_native(self.send("newMTL4CommandQueue", Pointer(Void)), owned: true)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice newMTL4CommandQueueWithDescriptor:error:]
    def new_mtl4_command_queue_with_descriptor_error(descriptor : Metal4CommandQueueDescriptor, error : ObjectPointer(NativeError)) : Metal4CommandQueue | Nil
      Metal4CommandQueue.from_native(self.send("newMTL4CommandQueueWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLDevice newCommandBuffer]
    def new_command_buffer : Metal4CommandBuffer | Nil
      Metal4CommandBuffer.from_native(self.send("newCommandBuffer", Pointer(Void)), owned: true)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice newArgumentTableWithDescriptor:error:]
    def new_argument_table_with_descriptor_error(descriptor : Metal4ArgumentTableDescriptor, error : ObjectPointer(NativeError)) : Metal4ArgumentTable | Nil
      Metal4ArgumentTable.from_native(self.send("newArgumentTableWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLDevice newTextureViewPoolWithDescriptor:error:]
    def new_texture_view_pool_with_descriptor_error(descriptor : ResourceViewPoolDescriptor, error : ObjectPointer(NativeError)) : TextureViewPool | Nil
      TextureViewPool.from_native(self.send("newTextureViewPoolWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLDevice newCompilerWithDescriptor:error:]
    def new_compiler_with_descriptor_error(descriptor : Metal4CompilerDescriptor, error : ObjectPointer(NativeError)) : Metal4Compiler | Nil
      Metal4Compiler.from_native(self.send("newCompilerWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLDevice newArchiveWithURL:error:]
    def new_archive_with_url_error(url : URL, error : ObjectPointer(NativeError)) : Metal4Archive | Nil
      Metal4Archive.from_native(self.send("newArchiveWithURL:error:", Pointer(Void), url.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, url, error})
    end

    # -[MTLDevice newPipelineDataSetSerializerWithDescriptor:]
    def new_pipeline_data_set_serializer_with_descriptor(descriptor : Metal4PipelineDataSetSerializerDescriptor) : Metal4PipelineDataSetSerializer
      Metal4PipelineDataSetSerializer.from_native(self.send("newPipelineDataSetSerializerWithDescriptor:", Pointer(Void), descriptor.to_unsafe), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLDevice newBufferWithLength:options:placementSparsePageSize:]
    def new_buffer_with_length_options_placement_sparse_page_size(length : UInt64, options : ResourceOptions, placement_sparse_page_size : SparsePageSize) : Buffer | Nil
      Buffer.from_native(self.send("newBufferWithLength:options:placementSparsePageSize:", Pointer(Void), length, options.value, placement_sparse_page_size.value), owned: true)
    ensure
      Metal.keep_alive({self, length, options, placement_sparse_page_size})
    end

    # -[MTLDevice newCounterHeapWithDescriptor:error:]
    def new_counter_heap_with_descriptor_error(descriptor : Metal4CounterHeapDescriptor, error : ObjectPointer(NativeError)) : Metal4CounterHeap | Nil
      Metal4CounterHeap.from_native(self.send("newCounterHeapWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLDevice sizeOfCounterHeapEntry:]
    def size_of_counter_heap_entry(type_ : Metal4CounterHeapType) : UInt64
      self.send("sizeOfCounterHeapEntry:", UInt64, type_.value)
    ensure
      Metal.keep_alive({self, type_})
    end

    # -[MTLDevice queryTimestampFrequency]
    def query_timestamp_frequency : UInt64
      self.send("queryTimestampFrequency", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice functionHandleWithBinaryFunction:]
    def function_handle_with_binary_function(function : Metal4BinaryFunction) : FunctionHandle | Nil
      FunctionHandle.from_native(self.send("functionHandleWithBinaryFunction:", Pointer(Void), function.to_unsafe), owned: false)
    ensure
      Metal.keep_alive({self, function})
    end

    # -[MTLDevice name]
    def name : String
      Object.read_string(self.send("name", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice registryID]
    def registry_id : UInt64
      self.send("registryID", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice architecture]
    def architecture : Architecture
      Architecture.from_native(self.send("architecture", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice maxThreadsPerThreadgroup]
    def max_threads_per_threadgroup : LibMetal::Size
      self.send("maxThreadsPerThreadgroup", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice isLowPower]
    def low_power : Bool
      self.send("isLowPower", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice isHeadless]
    def headless : Bool
      self.send("isHeadless", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice isRemovable]
    def removable : Bool
      self.send("isRemovable", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice hasUnifiedMemory]
    def has_unified_memory : Bool
      self.send("hasUnifiedMemory", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice recommendedMaxWorkingSetSize]
    def recommended_max_working_set_size : UInt64
      self.send("recommendedMaxWorkingSetSize", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice location]
    def location : DeviceLocation
      DeviceLocation.new(self.send("location", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice locationNumber]
    def location_number : UInt64
      self.send("locationNumber", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice maxTransferRate]
    def max_transfer_rate : UInt64
      self.send("maxTransferRate", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice isDepth24Stencil8PixelFormatSupported]
    def depth24_stencil8_pixel_format_supported : Bool
      self.send("isDepth24Stencil8PixelFormatSupported", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice readWriteTextureSupport]
    def read_write_texture_support : ReadWriteTextureTier
      ReadWriteTextureTier.new(self.send("readWriteTextureSupport", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice argumentBuffersSupport]
    def argument_buffers_support : ArgumentBuffersTier
      ArgumentBuffersTier.new(self.send("argumentBuffersSupport", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice areRasterOrderGroupsSupported]
    def raster_order_groups_supported : Bool
      self.send("areRasterOrderGroupsSupported", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice supports32BitFloatFiltering]
    def supports32_bit_float_filtering : Bool
      self.send("supports32BitFloatFiltering", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice supports32BitMSAA]
    def supports32_bit_msaa : Bool
      self.send("supports32BitMSAA", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice supportsQueryTextureLOD]
    def supports_query_texture_lod : Bool
      self.send("supportsQueryTextureLOD", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice supportsBCTextureCompression]
    def supports_bc_texture_compression : Bool
      self.send("supportsBCTextureCompression", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice supportsPullModelInterpolation]
    def supports_pull_model_interpolation : Bool
      self.send("supportsPullModelInterpolation", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice areBarycentricCoordsSupported]
    def barycentric_coords_supported : Bool
      self.send("areBarycentricCoordsSupported", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice supportsShaderBarycentricCoordinates]
    def supports_shader_barycentric_coordinates : Bool
      self.send("supportsShaderBarycentricCoordinates", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice currentAllocatedSize]
    def current_allocated_size : UInt64
      self.send("currentAllocatedSize", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice maxThreadgroupMemoryLength]
    def max_threadgroup_memory_length : UInt64
      self.send("maxThreadgroupMemoryLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice maxArgumentBufferSamplerCount]
    def max_argument_buffer_sampler_count : UInt64
      self.send("maxArgumentBufferSamplerCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice areProgrammableSamplePositionsSupported]
    def programmable_sample_positions_supported : Bool
      self.send("areProgrammableSamplePositionsSupported", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice peerGroupID]
    def peer_group_id : UInt64
      self.send("peerGroupID", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice peerIndex]
    def peer_index : UInt32
      self.send("peerIndex", UInt32)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice peerCount]
    def peer_count : UInt32
      self.send("peerCount", UInt32)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice sparseTileSizeInBytes]
    def sparse_tile_size_in_bytes : UInt64
      self.send("sparseTileSizeInBytes", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice maxBufferLength]
    def max_buffer_length : UInt64
      self.send("maxBufferLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice counterSets]
    def counter_sets : NativeArray(CounterSet) | Nil
      NativeArray(CounterSet).from_native(self.send("counterSets", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice supportsDynamicLibraries]
    def supports_dynamic_libraries : Bool
      self.send("supportsDynamicLibraries", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice supportsRenderDynamicLibraries]
    def supports_render_dynamic_libraries : Bool
      self.send("supportsRenderDynamicLibraries", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice supportsPlacementSparse]
    def supports_placement_sparse : Bool
      self.send("supportsPlacementSparse", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice supportsRaytracing]
    def supports_raytracing : Bool
      self.send("supportsRaytracing", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice supportsFunctionPointers]
    def supports_function_pointers : Bool
      self.send("supportsFunctionPointers", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice supportsFunctionPointersFromRender]
    def supports_function_pointers_from_render : Bool
      self.send("supportsFunctionPointersFromRender", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice supportsRaytracingFromRender]
    def supports_raytracing_from_render : Bool
      self.send("supportsRaytracingFromRender", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice supportsPrimitiveMotionBlur]
    def supports_primitive_motion_blur : Bool
      self.send("supportsPrimitiveMotionBlur", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice shouldMaximizeConcurrentCompilation]
    def should_maximize_concurrent_compilation : Bool
      self.send("shouldMaximizeConcurrentCompilation", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDevice setShouldMaximizeConcurrentCompilation:]
    def should_maximize_concurrent_compilation=(should_maximize_concurrent_compilation : Bool) : Nil
      self.send("setShouldMaximizeConcurrentCompilation:", Void, should_maximize_concurrent_compilation)
    ensure
      Metal.keep_alive({self, should_maximize_concurrent_compilation})
    end

    # -[MTLDevice maximumConcurrentCompilationTaskCount]
    def maximum_concurrent_compilation_task_count : UInt64
      self.send("maximumConcurrentCompilationTaskCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class Fence < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLFence device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFence label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFence setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end
  end

  class ResourceStatePassSampleBufferAttachmentDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLResourceStatePassSampleBufferAttachmentDescriptor"), owned: true)
    end

    # -[MTLResourceStatePassSampleBufferAttachmentDescriptor sampleBuffer]
    def sample_buffer : CounterSampleBuffer | Nil
      CounterSampleBuffer.from_native(self.send("sampleBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResourceStatePassSampleBufferAttachmentDescriptor setSampleBuffer:]
    def sample_buffer=(sample_buffer : CounterSampleBuffer | Nil) : Nil
      self.send("setSampleBuffer:", Void, (sample_buffer ? sample_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, sample_buffer})
    end

    # -[MTLResourceStatePassSampleBufferAttachmentDescriptor startOfEncoderSampleIndex]
    def start_of_encoder_sample_index : UInt64
      self.send("startOfEncoderSampleIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResourceStatePassSampleBufferAttachmentDescriptor setStartOfEncoderSampleIndex:]
    def start_of_encoder_sample_index=(start_of_encoder_sample_index : UInt64) : Nil
      self.send("setStartOfEncoderSampleIndex:", Void, start_of_encoder_sample_index)
    ensure
      Metal.keep_alive({self, start_of_encoder_sample_index})
    end

    # -[MTLResourceStatePassSampleBufferAttachmentDescriptor endOfEncoderSampleIndex]
    def end_of_encoder_sample_index : UInt64
      self.send("endOfEncoderSampleIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResourceStatePassSampleBufferAttachmentDescriptor setEndOfEncoderSampleIndex:]
    def end_of_encoder_sample_index=(end_of_encoder_sample_index : UInt64) : Nil
      self.send("setEndOfEncoderSampleIndex:", Void, end_of_encoder_sample_index)
    ensure
      Metal.keep_alive({self, end_of_encoder_sample_index})
    end
  end

  class ResourceStatePassSampleBufferAttachmentDescriptorArray < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLResourceStatePassSampleBufferAttachmentDescriptorArray"), owned: true)
    end

    # -[MTLResourceStatePassSampleBufferAttachmentDescriptorArray objectAtIndexedSubscript:]
    def object_at_indexed_subscript(attachment_index : UInt64) : ResourceStatePassSampleBufferAttachmentDescriptor
      ResourceStatePassSampleBufferAttachmentDescriptor.from_native(self.send("objectAtIndexedSubscript:", Pointer(Void), attachment_index), owned: false).not_nil!
    ensure
      Metal.keep_alive({self, attachment_index})
    end

    # -[MTLResourceStatePassSampleBufferAttachmentDescriptorArray setObject:atIndexedSubscript:]
    def set_object_at_indexed_subscript(attachment : ResourceStatePassSampleBufferAttachmentDescriptor | Nil, attachment_index : UInt64) : Nil
      self.send("setObject:atIndexedSubscript:", Void, (attachment ? attachment.to_unsafe : Pointer(Void).null), attachment_index)
    ensure
      Metal.keep_alive({self, attachment, attachment_index})
    end
  end

  class ResourceStatePassDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLResourceStatePassDescriptor"), owned: true)
    end

    # +[MTLResourceStatePassDescriptor resourceStatePassDescriptor]
    def self.resource_state_pass_descriptor : ResourceStatePassDescriptor
      ResourceStatePassDescriptor.from_native(Object.new(LibMetal.get_class("MTLResourceStatePassDescriptor")).send("resourceStatePassDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLResourceStatePassDescriptor sampleBufferAttachments]
    def sample_buffer_attachments : ResourceStatePassSampleBufferAttachmentDescriptorArray
      ResourceStatePassSampleBufferAttachmentDescriptorArray.from_native(self.send("sampleBufferAttachments", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end
  end

  class ResourceStateCommandEncoder < CommandEncoder
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLResourceStateCommandEncoder updateTextureMappings:mode:regions:mipLevels:slices:numRegions:]
    def update_texture_mappings_mode_regions_mip_levels_slices_num_regions(texture : Texture, mode : SparseTextureMappingMode, regions : Pointer(LibMetal::Region), mip_levels : Pointer(UInt64), slices : Pointer(UInt64), num_regions : UInt64) : Nil
      retain_encoded(texture)
      self.send("updateTextureMappings:mode:regions:mipLevels:slices:numRegions:", Void, texture.to_unsafe, mode.value, regions, mip_levels, slices, num_regions)
    ensure
      Metal.keep_alive({self, texture, mode, regions, mip_levels, slices, num_regions})
    end

    # -[MTLResourceStateCommandEncoder updateTextureMapping:mode:region:mipLevel:slice:]
    def update_texture_mapping_mode_region_mip_level_slice(texture : Texture, mode : SparseTextureMappingMode, region : LibMetal::Region, mip_level : UInt64, slice : UInt64) : Nil
      retain_encoded(texture)
      self.send("updateTextureMapping:mode:region:mipLevel:slice:", Void, texture.to_unsafe, mode.value, region, mip_level, slice)
    ensure
      Metal.keep_alive({self, texture, mode, region, mip_level, slice})
    end

    # -[MTLResourceStateCommandEncoder updateTextureMapping:mode:indirectBuffer:indirectBufferOffset:]
    def update_texture_mapping_mode_indirect_buffer_indirect_buffer_offset(texture : Texture, mode : SparseTextureMappingMode, indirect_buffer : Buffer, indirect_buffer_offset : UInt64) : Nil
      retain_encoded(texture)
      retain_encoded(indirect_buffer)
      self.send("updateTextureMapping:mode:indirectBuffer:indirectBufferOffset:", Void, texture.to_unsafe, mode.value, indirect_buffer.to_unsafe, indirect_buffer_offset)
    ensure
      Metal.keep_alive({self, texture, mode, indirect_buffer, indirect_buffer_offset})
    end

    # -[MTLResourceStateCommandEncoder updateFence:]
    def update_fence(fence : Fence) : Nil
      retain_encoded(fence)
      self.send("updateFence:", Void, fence.to_unsafe)
    ensure
      Metal.keep_alive({self, fence})
    end

    # -[MTLResourceStateCommandEncoder waitForFence:]
    def wait_for_fence(fence : Fence) : Nil
      retain_encoded(fence)
      self.send("waitForFence:", Void, fence.to_unsafe)
    ensure
      Metal.keep_alive({self, fence})
    end

    # -[MTLResourceStateCommandEncoder moveTextureMappingsFromTexture:sourceSlice:sourceLevel:sourceOrigin:sourceSize:toTexture:destinationSlice:destinationLevel:destinationOrigin:]
    def move_texture_mappings_from_texture_source_slice_source_level_source_origin_source_size_to_texture_destination_slice_destination_level_destination_origin(source_texture : Texture, source_slice : UInt64, source_level : UInt64, source_origin : LibMetal::Origin, source_size : LibMetal::Size, destination_texture : Texture, destination_slice : UInt64, destination_level : UInt64, destination_origin : LibMetal::Origin) : Nil
      retain_encoded(source_texture)
      retain_encoded(destination_texture)
      self.send("moveTextureMappingsFromTexture:sourceSlice:sourceLevel:sourceOrigin:sourceSize:toTexture:destinationSlice:destinationLevel:destinationOrigin:", Void, source_texture.to_unsafe, source_slice, source_level, source_origin, source_size, destination_texture.to_unsafe, destination_slice, destination_level, destination_origin)
    ensure
      Metal.keep_alive({self, source_texture, source_slice, source_level, source_origin, source_size, destination_texture, destination_slice, destination_level, destination_origin})
    end
  end

  class RenderPassAttachmentDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLRenderPassAttachmentDescriptor"), owned: true)
    end

    # -[MTLRenderPassAttachmentDescriptor texture]
    def texture : Texture | Nil
      Texture.from_native(self.send("texture", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassAttachmentDescriptor setTexture:]
    def texture=(texture : Texture | Nil) : Nil
      self.send("setTexture:", Void, (texture ? texture.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, texture})
    end

    # -[MTLRenderPassAttachmentDescriptor level]
    def level : UInt64
      self.send("level", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassAttachmentDescriptor setLevel:]
    def level=(level : UInt64) : Nil
      self.send("setLevel:", Void, level)
    ensure
      Metal.keep_alive({self, level})
    end

    # -[MTLRenderPassAttachmentDescriptor slice]
    def slice : UInt64
      self.send("slice", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassAttachmentDescriptor setSlice:]
    def slice=(slice : UInt64) : Nil
      self.send("setSlice:", Void, slice)
    ensure
      Metal.keep_alive({self, slice})
    end

    # -[MTLRenderPassAttachmentDescriptor depthPlane]
    def depth_plane : UInt64
      self.send("depthPlane", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassAttachmentDescriptor setDepthPlane:]
    def depth_plane=(depth_plane : UInt64) : Nil
      self.send("setDepthPlane:", Void, depth_plane)
    ensure
      Metal.keep_alive({self, depth_plane})
    end

    # -[MTLRenderPassAttachmentDescriptor resolveTexture]
    def resolve_texture : Texture | Nil
      Texture.from_native(self.send("resolveTexture", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassAttachmentDescriptor setResolveTexture:]
    def resolve_texture=(resolve_texture : Texture | Nil) : Nil
      self.send("setResolveTexture:", Void, (resolve_texture ? resolve_texture.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, resolve_texture})
    end

    # -[MTLRenderPassAttachmentDescriptor resolveLevel]
    def resolve_level : UInt64
      self.send("resolveLevel", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassAttachmentDescriptor setResolveLevel:]
    def resolve_level=(resolve_level : UInt64) : Nil
      self.send("setResolveLevel:", Void, resolve_level)
    ensure
      Metal.keep_alive({self, resolve_level})
    end

    # -[MTLRenderPassAttachmentDescriptor resolveSlice]
    def resolve_slice : UInt64
      self.send("resolveSlice", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassAttachmentDescriptor setResolveSlice:]
    def resolve_slice=(resolve_slice : UInt64) : Nil
      self.send("setResolveSlice:", Void, resolve_slice)
    ensure
      Metal.keep_alive({self, resolve_slice})
    end

    # -[MTLRenderPassAttachmentDescriptor resolveDepthPlane]
    def resolve_depth_plane : UInt64
      self.send("resolveDepthPlane", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassAttachmentDescriptor setResolveDepthPlane:]
    def resolve_depth_plane=(resolve_depth_plane : UInt64) : Nil
      self.send("setResolveDepthPlane:", Void, resolve_depth_plane)
    ensure
      Metal.keep_alive({self, resolve_depth_plane})
    end

    # -[MTLRenderPassAttachmentDescriptor loadAction]
    def load_action : LoadAction
      LoadAction.new(self.send("loadAction", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassAttachmentDescriptor setLoadAction:]
    def load_action=(load_action : LoadAction) : Nil
      self.send("setLoadAction:", Void, load_action.value)
    ensure
      Metal.keep_alive({self, load_action})
    end

    # -[MTLRenderPassAttachmentDescriptor storeAction]
    def store_action : StoreAction
      StoreAction.new(self.send("storeAction", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassAttachmentDescriptor setStoreAction:]
    def store_action=(store_action : StoreAction) : Nil
      self.send("setStoreAction:", Void, store_action.value)
    ensure
      Metal.keep_alive({self, store_action})
    end

    # -[MTLRenderPassAttachmentDescriptor storeActionOptions]
    def store_action_options : StoreActionOptions
      StoreActionOptions.new(self.send("storeActionOptions", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassAttachmentDescriptor setStoreActionOptions:]
    def store_action_options=(store_action_options : StoreActionOptions) : Nil
      self.send("setStoreActionOptions:", Void, store_action_options.value)
    ensure
      Metal.keep_alive({self, store_action_options})
    end
  end

  class RenderPassColorAttachmentDescriptor < RenderPassAttachmentDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLRenderPassColorAttachmentDescriptor"), owned: true)
    end

    # -[MTLRenderPassColorAttachmentDescriptor clearColor]
    def clear_color : LibMetal::ClearColor
      self.send("clearColor", LibMetal::ClearColor)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassColorAttachmentDescriptor setClearColor:]
    def clear_color=(clear_color : LibMetal::ClearColor) : Nil
      self.send("setClearColor:", Void, clear_color)
    ensure
      Metal.keep_alive({self, clear_color})
    end
  end

  class RenderPassDepthAttachmentDescriptor < RenderPassAttachmentDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLRenderPassDepthAttachmentDescriptor"), owned: true)
    end

    # -[MTLRenderPassDepthAttachmentDescriptor clearDepth]
    def clear_depth : Float64
      self.send("clearDepth", Float64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassDepthAttachmentDescriptor setClearDepth:]
    def clear_depth=(clear_depth : Float64) : Nil
      self.send("setClearDepth:", Void, clear_depth)
    ensure
      Metal.keep_alive({self, clear_depth})
    end

    # -[MTLRenderPassDepthAttachmentDescriptor depthResolveFilter]
    def depth_resolve_filter : MultisampleDepthResolveFilter
      MultisampleDepthResolveFilter.new(self.send("depthResolveFilter", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassDepthAttachmentDescriptor setDepthResolveFilter:]
    def depth_resolve_filter=(depth_resolve_filter : MultisampleDepthResolveFilter) : Nil
      self.send("setDepthResolveFilter:", Void, depth_resolve_filter.value)
    ensure
      Metal.keep_alive({self, depth_resolve_filter})
    end
  end

  class RenderPassStencilAttachmentDescriptor < RenderPassAttachmentDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLRenderPassStencilAttachmentDescriptor"), owned: true)
    end

    # -[MTLRenderPassStencilAttachmentDescriptor clearStencil]
    def clear_stencil : UInt32
      self.send("clearStencil", UInt32)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassStencilAttachmentDescriptor setClearStencil:]
    def clear_stencil=(clear_stencil : UInt32) : Nil
      self.send("setClearStencil:", Void, clear_stencil)
    ensure
      Metal.keep_alive({self, clear_stencil})
    end

    # -[MTLRenderPassStencilAttachmentDescriptor stencilResolveFilter]
    def stencil_resolve_filter : MultisampleStencilResolveFilter
      MultisampleStencilResolveFilter.new(self.send("stencilResolveFilter", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassStencilAttachmentDescriptor setStencilResolveFilter:]
    def stencil_resolve_filter=(stencil_resolve_filter : MultisampleStencilResolveFilter) : Nil
      self.send("setStencilResolveFilter:", Void, stencil_resolve_filter.value)
    ensure
      Metal.keep_alive({self, stencil_resolve_filter})
    end
  end

  class RenderPassColorAttachmentDescriptorArray < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLRenderPassColorAttachmentDescriptorArray"), owned: true)
    end

    # -[MTLRenderPassColorAttachmentDescriptorArray objectAtIndexedSubscript:]
    def object_at_indexed_subscript(attachment_index : UInt64) : RenderPassColorAttachmentDescriptor
      RenderPassColorAttachmentDescriptor.from_native(self.send("objectAtIndexedSubscript:", Pointer(Void), attachment_index), owned: false).not_nil!
    ensure
      Metal.keep_alive({self, attachment_index})
    end

    # -[MTLRenderPassColorAttachmentDescriptorArray setObject:atIndexedSubscript:]
    def set_object_at_indexed_subscript(attachment : RenderPassColorAttachmentDescriptor | Nil, attachment_index : UInt64) : Nil
      self.send("setObject:atIndexedSubscript:", Void, (attachment ? attachment.to_unsafe : Pointer(Void).null), attachment_index)
    ensure
      Metal.keep_alive({self, attachment, attachment_index})
    end
  end

  class RenderPassSampleBufferAttachmentDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLRenderPassSampleBufferAttachmentDescriptor"), owned: true)
    end

    # -[MTLRenderPassSampleBufferAttachmentDescriptor sampleBuffer]
    def sample_buffer : CounterSampleBuffer | Nil
      CounterSampleBuffer.from_native(self.send("sampleBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassSampleBufferAttachmentDescriptor setSampleBuffer:]
    def sample_buffer=(sample_buffer : CounterSampleBuffer | Nil) : Nil
      self.send("setSampleBuffer:", Void, (sample_buffer ? sample_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, sample_buffer})
    end

    # -[MTLRenderPassSampleBufferAttachmentDescriptor startOfVertexSampleIndex]
    def start_of_vertex_sample_index : UInt64
      self.send("startOfVertexSampleIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassSampleBufferAttachmentDescriptor setStartOfVertexSampleIndex:]
    def start_of_vertex_sample_index=(start_of_vertex_sample_index : UInt64) : Nil
      self.send("setStartOfVertexSampleIndex:", Void, start_of_vertex_sample_index)
    ensure
      Metal.keep_alive({self, start_of_vertex_sample_index})
    end

    # -[MTLRenderPassSampleBufferAttachmentDescriptor endOfVertexSampleIndex]
    def end_of_vertex_sample_index : UInt64
      self.send("endOfVertexSampleIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassSampleBufferAttachmentDescriptor setEndOfVertexSampleIndex:]
    def end_of_vertex_sample_index=(end_of_vertex_sample_index : UInt64) : Nil
      self.send("setEndOfVertexSampleIndex:", Void, end_of_vertex_sample_index)
    ensure
      Metal.keep_alive({self, end_of_vertex_sample_index})
    end

    # -[MTLRenderPassSampleBufferAttachmentDescriptor startOfFragmentSampleIndex]
    def start_of_fragment_sample_index : UInt64
      self.send("startOfFragmentSampleIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassSampleBufferAttachmentDescriptor setStartOfFragmentSampleIndex:]
    def start_of_fragment_sample_index=(start_of_fragment_sample_index : UInt64) : Nil
      self.send("setStartOfFragmentSampleIndex:", Void, start_of_fragment_sample_index)
    ensure
      Metal.keep_alive({self, start_of_fragment_sample_index})
    end

    # -[MTLRenderPassSampleBufferAttachmentDescriptor endOfFragmentSampleIndex]
    def end_of_fragment_sample_index : UInt64
      self.send("endOfFragmentSampleIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassSampleBufferAttachmentDescriptor setEndOfFragmentSampleIndex:]
    def end_of_fragment_sample_index=(end_of_fragment_sample_index : UInt64) : Nil
      self.send("setEndOfFragmentSampleIndex:", Void, end_of_fragment_sample_index)
    ensure
      Metal.keep_alive({self, end_of_fragment_sample_index})
    end
  end

  class RenderPassSampleBufferAttachmentDescriptorArray < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLRenderPassSampleBufferAttachmentDescriptorArray"), owned: true)
    end

    # -[MTLRenderPassSampleBufferAttachmentDescriptorArray objectAtIndexedSubscript:]
    def object_at_indexed_subscript(attachment_index : UInt64) : RenderPassSampleBufferAttachmentDescriptor
      RenderPassSampleBufferAttachmentDescriptor.from_native(self.send("objectAtIndexedSubscript:", Pointer(Void), attachment_index), owned: false).not_nil!
    ensure
      Metal.keep_alive({self, attachment_index})
    end

    # -[MTLRenderPassSampleBufferAttachmentDescriptorArray setObject:atIndexedSubscript:]
    def set_object_at_indexed_subscript(attachment : RenderPassSampleBufferAttachmentDescriptor | Nil, attachment_index : UInt64) : Nil
      self.send("setObject:atIndexedSubscript:", Void, (attachment ? attachment.to_unsafe : Pointer(Void).null), attachment_index)
    ensure
      Metal.keep_alive({self, attachment, attachment_index})
    end
  end

  class RenderPassDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLRenderPassDescriptor"), owned: true)
    end

    # +[MTLRenderPassDescriptor renderPassDescriptor]
    def self.render_pass_descriptor : RenderPassDescriptor
      RenderPassDescriptor.from_native(Object.new(LibMetal.get_class("MTLRenderPassDescriptor")).send("renderPassDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLRenderPassDescriptor setSamplePositions:count:]
    def set_sample_positions_count(positions : Pointer(LibMetal::SamplePosition), count : UInt64) : Nil
      self.send("setSamplePositions:count:", Void, positions, count)
    ensure
      Metal.keep_alive({self, positions, count})
    end

    # -[MTLRenderPassDescriptor getSamplePositions:count:]
    def get_sample_positions_count(positions : Pointer(LibMetal::SamplePosition), count : UInt64) : UInt64
      self.send("getSamplePositions:count:", UInt64, positions, count)
    ensure
      Metal.keep_alive({self, positions, count})
    end

    # -[MTLRenderPassDescriptor colorAttachments]
    def color_attachments : RenderPassColorAttachmentDescriptorArray
      RenderPassColorAttachmentDescriptorArray.from_native(self.send("colorAttachments", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassDescriptor depthAttachment]
    def depth_attachment : RenderPassDepthAttachmentDescriptor
      RenderPassDepthAttachmentDescriptor.from_native(self.send("depthAttachment", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassDescriptor setDepthAttachment:]
    def depth_attachment=(depth_attachment : RenderPassDepthAttachmentDescriptor | Nil) : Nil
      self.send("setDepthAttachment:", Void, (depth_attachment ? depth_attachment.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, depth_attachment})
    end

    # -[MTLRenderPassDescriptor stencilAttachment]
    def stencil_attachment : RenderPassStencilAttachmentDescriptor
      RenderPassStencilAttachmentDescriptor.from_native(self.send("stencilAttachment", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassDescriptor setStencilAttachment:]
    def stencil_attachment=(stencil_attachment : RenderPassStencilAttachmentDescriptor | Nil) : Nil
      self.send("setStencilAttachment:", Void, (stencil_attachment ? stencil_attachment.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, stencil_attachment})
    end

    # -[MTLRenderPassDescriptor visibilityResultBuffer]
    def visibility_result_buffer : Buffer | Nil
      Buffer.from_native(self.send("visibilityResultBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassDescriptor setVisibilityResultBuffer:]
    def visibility_result_buffer=(visibility_result_buffer : Buffer | Nil) : Nil
      self.send("setVisibilityResultBuffer:", Void, (visibility_result_buffer ? visibility_result_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, visibility_result_buffer})
    end

    # -[MTLRenderPassDescriptor renderTargetArrayLength]
    def render_target_array_length : UInt64
      self.send("renderTargetArrayLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassDescriptor setRenderTargetArrayLength:]
    def render_target_array_length=(render_target_array_length : UInt64) : Nil
      self.send("setRenderTargetArrayLength:", Void, render_target_array_length)
    ensure
      Metal.keep_alive({self, render_target_array_length})
    end

    # -[MTLRenderPassDescriptor imageblockSampleLength]
    def imageblock_sample_length : UInt64
      self.send("imageblockSampleLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassDescriptor setImageblockSampleLength:]
    def imageblock_sample_length=(imageblock_sample_length : UInt64) : Nil
      self.send("setImageblockSampleLength:", Void, imageblock_sample_length)
    ensure
      Metal.keep_alive({self, imageblock_sample_length})
    end

    # -[MTLRenderPassDescriptor threadgroupMemoryLength]
    def threadgroup_memory_length : UInt64
      self.send("threadgroupMemoryLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassDescriptor setThreadgroupMemoryLength:]
    def threadgroup_memory_length=(threadgroup_memory_length : UInt64) : Nil
      self.send("setThreadgroupMemoryLength:", Void, threadgroup_memory_length)
    ensure
      Metal.keep_alive({self, threadgroup_memory_length})
    end

    # -[MTLRenderPassDescriptor tileWidth]
    def tile_width : UInt64
      self.send("tileWidth", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassDescriptor setTileWidth:]
    def tile_width=(tile_width : UInt64) : Nil
      self.send("setTileWidth:", Void, tile_width)
    ensure
      Metal.keep_alive({self, tile_width})
    end

    # -[MTLRenderPassDescriptor tileHeight]
    def tile_height : UInt64
      self.send("tileHeight", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassDescriptor setTileHeight:]
    def tile_height=(tile_height : UInt64) : Nil
      self.send("setTileHeight:", Void, tile_height)
    ensure
      Metal.keep_alive({self, tile_height})
    end

    # -[MTLRenderPassDescriptor defaultRasterSampleCount]
    def default_raster_sample_count : UInt64
      self.send("defaultRasterSampleCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassDescriptor setDefaultRasterSampleCount:]
    def default_raster_sample_count=(default_raster_sample_count : UInt64) : Nil
      self.send("setDefaultRasterSampleCount:", Void, default_raster_sample_count)
    ensure
      Metal.keep_alive({self, default_raster_sample_count})
    end

    # -[MTLRenderPassDescriptor renderTargetWidth]
    def render_target_width : UInt64
      self.send("renderTargetWidth", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassDescriptor setRenderTargetWidth:]
    def render_target_width=(render_target_width : UInt64) : Nil
      self.send("setRenderTargetWidth:", Void, render_target_width)
    ensure
      Metal.keep_alive({self, render_target_width})
    end

    # -[MTLRenderPassDescriptor renderTargetHeight]
    def render_target_height : UInt64
      self.send("renderTargetHeight", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassDescriptor setRenderTargetHeight:]
    def render_target_height=(render_target_height : UInt64) : Nil
      self.send("setRenderTargetHeight:", Void, render_target_height)
    ensure
      Metal.keep_alive({self, render_target_height})
    end

    # -[MTLRenderPassDescriptor rasterizationRateMap]
    def rasterization_rate_map : RasterizationRateMap | Nil
      RasterizationRateMap.from_native(self.send("rasterizationRateMap", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassDescriptor setRasterizationRateMap:]
    def rasterization_rate_map=(rasterization_rate_map : RasterizationRateMap | Nil) : Nil
      self.send("setRasterizationRateMap:", Void, (rasterization_rate_map ? rasterization_rate_map.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, rasterization_rate_map})
    end

    # -[MTLRenderPassDescriptor sampleBufferAttachments]
    def sample_buffer_attachments : RenderPassSampleBufferAttachmentDescriptorArray
      RenderPassSampleBufferAttachmentDescriptorArray.from_native(self.send("sampleBufferAttachments", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassDescriptor visibilityResultType]
    def visibility_result_type : VisibilityResultType
      VisibilityResultType.new(self.send("visibilityResultType", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassDescriptor setVisibilityResultType:]
    def visibility_result_type=(visibility_result_type : VisibilityResultType) : Nil
      self.send("setVisibilityResultType:", Void, visibility_result_type.value)
    ensure
      Metal.keep_alive({self, visibility_result_type})
    end

    # -[MTLRenderPassDescriptor supportColorAttachmentMapping]
    def support_color_attachment_mapping : Bool
      self.send("supportColorAttachmentMapping", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPassDescriptor setSupportColorAttachmentMapping:]
    def support_color_attachment_mapping=(support_color_attachment_mapping : Bool) : Nil
      self.send("setSupportColorAttachmentMapping:", Void, support_color_attachment_mapping)
    ensure
      Metal.keep_alive({self, support_color_attachment_mapping})
    end
  end

  class BlitPassSampleBufferAttachmentDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLBlitPassSampleBufferAttachmentDescriptor"), owned: true)
    end

    # -[MTLBlitPassSampleBufferAttachmentDescriptor sampleBuffer]
    def sample_buffer : CounterSampleBuffer | Nil
      CounterSampleBuffer.from_native(self.send("sampleBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBlitPassSampleBufferAttachmentDescriptor setSampleBuffer:]
    def sample_buffer=(sample_buffer : CounterSampleBuffer | Nil) : Nil
      self.send("setSampleBuffer:", Void, (sample_buffer ? sample_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, sample_buffer})
    end

    # -[MTLBlitPassSampleBufferAttachmentDescriptor startOfEncoderSampleIndex]
    def start_of_encoder_sample_index : UInt64
      self.send("startOfEncoderSampleIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBlitPassSampleBufferAttachmentDescriptor setStartOfEncoderSampleIndex:]
    def start_of_encoder_sample_index=(start_of_encoder_sample_index : UInt64) : Nil
      self.send("setStartOfEncoderSampleIndex:", Void, start_of_encoder_sample_index)
    ensure
      Metal.keep_alive({self, start_of_encoder_sample_index})
    end

    # -[MTLBlitPassSampleBufferAttachmentDescriptor endOfEncoderSampleIndex]
    def end_of_encoder_sample_index : UInt64
      self.send("endOfEncoderSampleIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBlitPassSampleBufferAttachmentDescriptor setEndOfEncoderSampleIndex:]
    def end_of_encoder_sample_index=(end_of_encoder_sample_index : UInt64) : Nil
      self.send("setEndOfEncoderSampleIndex:", Void, end_of_encoder_sample_index)
    ensure
      Metal.keep_alive({self, end_of_encoder_sample_index})
    end
  end

  class BlitPassSampleBufferAttachmentDescriptorArray < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLBlitPassSampleBufferAttachmentDescriptorArray"), owned: true)
    end

    # -[MTLBlitPassSampleBufferAttachmentDescriptorArray objectAtIndexedSubscript:]
    def object_at_indexed_subscript(attachment_index : UInt64) : BlitPassSampleBufferAttachmentDescriptor
      BlitPassSampleBufferAttachmentDescriptor.from_native(self.send("objectAtIndexedSubscript:", Pointer(Void), attachment_index), owned: false).not_nil!
    ensure
      Metal.keep_alive({self, attachment_index})
    end

    # -[MTLBlitPassSampleBufferAttachmentDescriptorArray setObject:atIndexedSubscript:]
    def set_object_at_indexed_subscript(attachment : BlitPassSampleBufferAttachmentDescriptor | Nil, attachment_index : UInt64) : Nil
      self.send("setObject:atIndexedSubscript:", Void, (attachment ? attachment.to_unsafe : Pointer(Void).null), attachment_index)
    ensure
      Metal.keep_alive({self, attachment, attachment_index})
    end
  end

  class BlitPassDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLBlitPassDescriptor"), owned: true)
    end

    # +[MTLBlitPassDescriptor blitPassDescriptor]
    def self.blit_pass_descriptor : BlitPassDescriptor
      BlitPassDescriptor.from_native(Object.new(LibMetal.get_class("MTLBlitPassDescriptor")).send("blitPassDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLBlitPassDescriptor sampleBufferAttachments]
    def sample_buffer_attachments : BlitPassSampleBufferAttachmentDescriptorArray
      BlitPassSampleBufferAttachmentDescriptorArray.from_native(self.send("sampleBufferAttachments", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end
  end

  class BlitCommandEncoder < CommandEncoder
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLBlitCommandEncoder synchronizeResource:]
    def synchronize_resource(resource : Resource) : Nil
      retain_encoded(resource)
      self.send("synchronizeResource:", Void, resource.to_unsafe)
    ensure
      Metal.keep_alive({self, resource})
    end

    # -[MTLBlitCommandEncoder synchronizeTexture:slice:level:]
    def synchronize_texture_slice_level(texture : Texture, slice : UInt64, level : UInt64) : Nil
      retain_encoded(texture)
      self.send("synchronizeTexture:slice:level:", Void, texture.to_unsafe, slice, level)
    ensure
      Metal.keep_alive({self, texture, slice, level})
    end

    # -[MTLBlitCommandEncoder copyFromTexture:sourceSlice:sourceLevel:sourceOrigin:sourceSize:toTexture:destinationSlice:destinationLevel:destinationOrigin:]
    def copy_from_texture_source_slice_source_level_source_origin_source_size_to_texture_destination_slice_destination_level_destination_origin(source_texture : Texture, source_slice : UInt64, source_level : UInt64, source_origin : LibMetal::Origin, source_size : LibMetal::Size, destination_texture : Texture, destination_slice : UInt64, destination_level : UInt64, destination_origin : LibMetal::Origin) : Nil
      retain_encoded(source_texture)
      retain_encoded(destination_texture)
      self.send("copyFromTexture:sourceSlice:sourceLevel:sourceOrigin:sourceSize:toTexture:destinationSlice:destinationLevel:destinationOrigin:", Void, source_texture.to_unsafe, source_slice, source_level, source_origin, source_size, destination_texture.to_unsafe, destination_slice, destination_level, destination_origin)
    ensure
      Metal.keep_alive({self, source_texture, source_slice, source_level, source_origin, source_size, destination_texture, destination_slice, destination_level, destination_origin})
    end

    # -[MTLBlitCommandEncoder copyFromBuffer:sourceOffset:sourceBytesPerRow:sourceBytesPerImage:sourceSize:toTexture:destinationSlice:destinationLevel:destinationOrigin:]
    def copy_from_buffer_source_offset_source_bytes_per_row_source_bytes_per_image_source_size_to_texture_destination_slice_destination_level_destination_origin(source_buffer : Buffer, source_offset : UInt64, source_bytes_per_row : UInt64, source_bytes_per_image : UInt64, source_size : LibMetal::Size, destination_texture : Texture, destination_slice : UInt64, destination_level : UInt64, destination_origin : LibMetal::Origin) : Nil
      retain_encoded(source_buffer)
      retain_encoded(destination_texture)
      self.send("copyFromBuffer:sourceOffset:sourceBytesPerRow:sourceBytesPerImage:sourceSize:toTexture:destinationSlice:destinationLevel:destinationOrigin:", Void, source_buffer.to_unsafe, source_offset, source_bytes_per_row, source_bytes_per_image, source_size, destination_texture.to_unsafe, destination_slice, destination_level, destination_origin)
    ensure
      Metal.keep_alive({self, source_buffer, source_offset, source_bytes_per_row, source_bytes_per_image, source_size, destination_texture, destination_slice, destination_level, destination_origin})
    end

    # -[MTLBlitCommandEncoder copyFromBuffer:sourceOffset:sourceBytesPerRow:sourceBytesPerImage:sourceSize:toTexture:destinationSlice:destinationLevel:destinationOrigin:options:]
    def copy_from_buffer_source_offset_source_bytes_per_row_source_bytes_per_image_source_size_to_texture_destination_slice_destination_level_destination_origin_options(source_buffer : Buffer, source_offset : UInt64, source_bytes_per_row : UInt64, source_bytes_per_image : UInt64, source_size : LibMetal::Size, destination_texture : Texture, destination_slice : UInt64, destination_level : UInt64, destination_origin : LibMetal::Origin, options : BlitOption) : Nil
      retain_encoded(source_buffer)
      retain_encoded(destination_texture)
      self.send("copyFromBuffer:sourceOffset:sourceBytesPerRow:sourceBytesPerImage:sourceSize:toTexture:destinationSlice:destinationLevel:destinationOrigin:options:", Void, source_buffer.to_unsafe, source_offset, source_bytes_per_row, source_bytes_per_image, source_size, destination_texture.to_unsafe, destination_slice, destination_level, destination_origin, options.value)
    ensure
      Metal.keep_alive({self, source_buffer, source_offset, source_bytes_per_row, source_bytes_per_image, source_size, destination_texture, destination_slice, destination_level, destination_origin, options})
    end

    # -[MTLBlitCommandEncoder copyFromTexture:sourceSlice:sourceLevel:sourceOrigin:sourceSize:toBuffer:destinationOffset:destinationBytesPerRow:destinationBytesPerImage:]
    def copy_from_texture_source_slice_source_level_source_origin_source_size_to_buffer_destination_offset_destination_bytes_per_row_destination_bytes_per_image(source_texture : Texture, source_slice : UInt64, source_level : UInt64, source_origin : LibMetal::Origin, source_size : LibMetal::Size, destination_buffer : Buffer, destination_offset : UInt64, destination_bytes_per_row : UInt64, destination_bytes_per_image : UInt64) : Nil
      retain_encoded(source_texture)
      retain_encoded(destination_buffer)
      self.send("copyFromTexture:sourceSlice:sourceLevel:sourceOrigin:sourceSize:toBuffer:destinationOffset:destinationBytesPerRow:destinationBytesPerImage:", Void, source_texture.to_unsafe, source_slice, source_level, source_origin, source_size, destination_buffer.to_unsafe, destination_offset, destination_bytes_per_row, destination_bytes_per_image)
    ensure
      Metal.keep_alive({self, source_texture, source_slice, source_level, source_origin, source_size, destination_buffer, destination_offset, destination_bytes_per_row, destination_bytes_per_image})
    end

    # -[MTLBlitCommandEncoder copyFromTexture:sourceSlice:sourceLevel:sourceOrigin:sourceSize:toBuffer:destinationOffset:destinationBytesPerRow:destinationBytesPerImage:options:]
    def copy_from_texture_source_slice_source_level_source_origin_source_size_to_buffer_destination_offset_destination_bytes_per_row_destination_bytes_per_image_options(source_texture : Texture, source_slice : UInt64, source_level : UInt64, source_origin : LibMetal::Origin, source_size : LibMetal::Size, destination_buffer : Buffer, destination_offset : UInt64, destination_bytes_per_row : UInt64, destination_bytes_per_image : UInt64, options : BlitOption) : Nil
      retain_encoded(source_texture)
      retain_encoded(destination_buffer)
      self.send("copyFromTexture:sourceSlice:sourceLevel:sourceOrigin:sourceSize:toBuffer:destinationOffset:destinationBytesPerRow:destinationBytesPerImage:options:", Void, source_texture.to_unsafe, source_slice, source_level, source_origin, source_size, destination_buffer.to_unsafe, destination_offset, destination_bytes_per_row, destination_bytes_per_image, options.value)
    ensure
      Metal.keep_alive({self, source_texture, source_slice, source_level, source_origin, source_size, destination_buffer, destination_offset, destination_bytes_per_row, destination_bytes_per_image, options})
    end

    # -[MTLBlitCommandEncoder generateMipmapsForTexture:]
    def generate_mipmaps_for_texture(texture : Texture) : Nil
      retain_encoded(texture)
      self.send("generateMipmapsForTexture:", Void, texture.to_unsafe)
    ensure
      Metal.keep_alive({self, texture})
    end

    # -[MTLBlitCommandEncoder fillBuffer:range:value:]
    def fill_buffer_range_value(buffer : Buffer, range : LibMetal::Range, value : UInt8) : Nil
      retain_encoded(buffer)
      self.send("fillBuffer:range:value:", Void, buffer.to_unsafe, range, value)
    ensure
      Metal.keep_alive({self, buffer, range, value})
    end

    # -[MTLBlitCommandEncoder copyFromTexture:sourceSlice:sourceLevel:toTexture:destinationSlice:destinationLevel:sliceCount:levelCount:]
    def copy_from_texture_source_slice_source_level_to_texture_destination_slice_destination_level_slice_count_level_count(source_texture : Texture, source_slice : UInt64, source_level : UInt64, destination_texture : Texture, destination_slice : UInt64, destination_level : UInt64, slice_count : UInt64, level_count : UInt64) : Nil
      retain_encoded(source_texture)
      retain_encoded(destination_texture)
      self.send("copyFromTexture:sourceSlice:sourceLevel:toTexture:destinationSlice:destinationLevel:sliceCount:levelCount:", Void, source_texture.to_unsafe, source_slice, source_level, destination_texture.to_unsafe, destination_slice, destination_level, slice_count, level_count)
    ensure
      Metal.keep_alive({self, source_texture, source_slice, source_level, destination_texture, destination_slice, destination_level, slice_count, level_count})
    end

    # -[MTLBlitCommandEncoder copyFromTexture:toTexture:]
    def copy_from_texture_to_texture(source_texture : Texture, destination_texture : Texture) : Nil
      retain_encoded(source_texture)
      retain_encoded(destination_texture)
      self.send("copyFromTexture:toTexture:", Void, source_texture.to_unsafe, destination_texture.to_unsafe)
    ensure
      Metal.keep_alive({self, source_texture, destination_texture})
    end

    # -[MTLBlitCommandEncoder copyFromBuffer:sourceOffset:toBuffer:destinationOffset:size:]
    def copy_from_buffer_source_offset_to_buffer_destination_offset_size(source_buffer : Buffer, source_offset : UInt64, destination_buffer : Buffer, destination_offset : UInt64, size : UInt64) : Nil
      retain_encoded(source_buffer)
      retain_encoded(destination_buffer)
      self.send("copyFromBuffer:sourceOffset:toBuffer:destinationOffset:size:", Void, source_buffer.to_unsafe, source_offset, destination_buffer.to_unsafe, destination_offset, size)
    ensure
      Metal.keep_alive({self, source_buffer, source_offset, destination_buffer, destination_offset, size})
    end

    # -[MTLBlitCommandEncoder updateFence:]
    def update_fence(fence : Fence) : Nil
      retain_encoded(fence)
      self.send("updateFence:", Void, fence.to_unsafe)
    ensure
      Metal.keep_alive({self, fence})
    end

    # -[MTLBlitCommandEncoder waitForFence:]
    def wait_for_fence(fence : Fence) : Nil
      retain_encoded(fence)
      self.send("waitForFence:", Void, fence.to_unsafe)
    ensure
      Metal.keep_alive({self, fence})
    end

    # -[MTLBlitCommandEncoder getTextureAccessCounters:region:mipLevel:slice:resetCounters:countersBuffer:countersBufferOffset:]
    def get_texture_access_counters_region_mip_level_slice_reset_counters_counters_buffer_counters_buffer_offset(texture : Texture, region : LibMetal::Region, mip_level : UInt64, slice : UInt64, reset_counters : Bool, counters_buffer : Buffer, counters_buffer_offset : UInt64) : Nil
      retain_encoded(texture)
      retain_encoded(counters_buffer)
      self.send("getTextureAccessCounters:region:mipLevel:slice:resetCounters:countersBuffer:countersBufferOffset:", Void, texture.to_unsafe, region, mip_level, slice, reset_counters, counters_buffer.to_unsafe, counters_buffer_offset)
    ensure
      Metal.keep_alive({self, texture, region, mip_level, slice, reset_counters, counters_buffer, counters_buffer_offset})
    end

    # -[MTLBlitCommandEncoder resetTextureAccessCounters:region:mipLevel:slice:]
    def reset_texture_access_counters_region_mip_level_slice(texture : Texture, region : LibMetal::Region, mip_level : UInt64, slice : UInt64) : Nil
      retain_encoded(texture)
      self.send("resetTextureAccessCounters:region:mipLevel:slice:", Void, texture.to_unsafe, region, mip_level, slice)
    ensure
      Metal.keep_alive({self, texture, region, mip_level, slice})
    end

    # -[MTLBlitCommandEncoder optimizeContentsForGPUAccess:]
    def optimize_contents_for_gpu_access(texture : Texture) : Nil
      retain_encoded(texture)
      self.send("optimizeContentsForGPUAccess:", Void, texture.to_unsafe)
    ensure
      Metal.keep_alive({self, texture})
    end

    # -[MTLBlitCommandEncoder optimizeContentsForGPUAccess:slice:level:]
    def optimize_contents_for_gpu_access_slice_level(texture : Texture, slice : UInt64, level : UInt64) : Nil
      retain_encoded(texture)
      self.send("optimizeContentsForGPUAccess:slice:level:", Void, texture.to_unsafe, slice, level)
    ensure
      Metal.keep_alive({self, texture, slice, level})
    end

    # -[MTLBlitCommandEncoder optimizeContentsForCPUAccess:]
    def optimize_contents_for_cpu_access(texture : Texture) : Nil
      retain_encoded(texture)
      self.send("optimizeContentsForCPUAccess:", Void, texture.to_unsafe)
    ensure
      Metal.keep_alive({self, texture})
    end

    # -[MTLBlitCommandEncoder optimizeContentsForCPUAccess:slice:level:]
    def optimize_contents_for_cpu_access_slice_level(texture : Texture, slice : UInt64, level : UInt64) : Nil
      retain_encoded(texture)
      self.send("optimizeContentsForCPUAccess:slice:level:", Void, texture.to_unsafe, slice, level)
    ensure
      Metal.keep_alive({self, texture, slice, level})
    end

    # -[MTLBlitCommandEncoder resetCommandsInBuffer:withRange:]
    def reset_commands_in_buffer_with_range(buffer : IndirectCommandBuffer, range : LibMetal::Range) : Nil
      retain_encoded(buffer)
      self.send("resetCommandsInBuffer:withRange:", Void, buffer.to_unsafe, range)
    ensure
      Metal.keep_alive({self, buffer, range})
    end

    # -[MTLBlitCommandEncoder copyIndirectCommandBuffer:sourceRange:destination:destinationIndex:]
    def copy_indirect_command_buffer_source_range_destination_destination_index(source : IndirectCommandBuffer, source_range : LibMetal::Range, destination : IndirectCommandBuffer, destination_index : UInt64) : Nil
      retain_encoded(source)
      retain_encoded(destination)
      self.send("copyIndirectCommandBuffer:sourceRange:destination:destinationIndex:", Void, source.to_unsafe, source_range, destination.to_unsafe, destination_index)
    ensure
      Metal.keep_alive({self, source, source_range, destination, destination_index})
    end

    # -[MTLBlitCommandEncoder optimizeIndirectCommandBuffer:withRange:]
    def optimize_indirect_command_buffer_with_range(indirect_command_buffer : IndirectCommandBuffer, range : LibMetal::Range) : Nil
      retain_encoded(indirect_command_buffer)
      self.send("optimizeIndirectCommandBuffer:withRange:", Void, indirect_command_buffer.to_unsafe, range)
    ensure
      Metal.keep_alive({self, indirect_command_buffer, range})
    end

    # -[MTLBlitCommandEncoder sampleCountersInBuffer:atSampleIndex:withBarrier:]
    def sample_counters_in_buffer_at_sample_index_with_barrier(sample_buffer : CounterSampleBuffer, sample_index : UInt64, barrier : Bool) : Nil
      retain_encoded(sample_buffer)
      self.send("sampleCountersInBuffer:atSampleIndex:withBarrier:", Void, sample_buffer.to_unsafe, sample_index, barrier)
    ensure
      Metal.keep_alive({self, sample_buffer, sample_index, barrier})
    end

    # -[MTLBlitCommandEncoder resolveCounters:inRange:destinationBuffer:destinationOffset:]
    def resolve_counters_in_range_destination_buffer_destination_offset(sample_buffer : CounterSampleBuffer, range : LibMetal::Range, destination_buffer : Buffer, destination_offset : UInt64) : Nil
      retain_encoded(sample_buffer)
      retain_encoded(destination_buffer)
      self.send("resolveCounters:inRange:destinationBuffer:destinationOffset:", Void, sample_buffer.to_unsafe, range, destination_buffer.to_unsafe, destination_offset)
    ensure
      Metal.keep_alive({self, sample_buffer, range, destination_buffer, destination_offset})
    end

    # -[MTLBlitCommandEncoder copyFromTensor:sourceOrigin:sourceDimensions:toTensor:destinationOrigin:destinationDimensions:]
    def copy_from_tensor_source_origin_source_dimensions_to_tensor_destination_origin_destination_dimensions(source_tensor : Tensor, source_origin : TensorExtents, source_dimensions : TensorExtents, destination_tensor : Tensor, destination_origin : TensorExtents, destination_dimensions : TensorExtents) : Nil
      retain_encoded(source_tensor)
      retain_encoded(source_origin)
      retain_encoded(source_dimensions)
      retain_encoded(destination_tensor)
      retain_encoded(destination_origin)
      retain_encoded(destination_dimensions)
      self.send("copyFromTensor:sourceOrigin:sourceDimensions:toTensor:destinationOrigin:destinationDimensions:", Void, source_tensor.to_unsafe, source_origin.to_unsafe, source_dimensions.to_unsafe, destination_tensor.to_unsafe, destination_origin.to_unsafe, destination_dimensions.to_unsafe)
    ensure
      Metal.keep_alive({self, source_tensor, source_origin, source_dimensions, destination_tensor, destination_origin, destination_dimensions})
    end
  end

  class CommandBufferDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLCommandBufferDescriptor"), owned: true)
    end

    # -[MTLCommandBufferDescriptor retainedReferences]
    def retained_references : Bool
      self.send("retainedReferences", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBufferDescriptor setRetainedReferences:]
    def retained_references=(retained_references : Bool) : Nil
      self.send("setRetainedReferences:", Void, retained_references)
    ensure
      Metal.keep_alive({self, retained_references})
    end

    # -[MTLCommandBufferDescriptor errorOptions]
    def error_options : CommandBufferErrorOption
      CommandBufferErrorOption.new(self.send("errorOptions", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBufferDescriptor setErrorOptions:]
    def error_options=(error_options : CommandBufferErrorOption) : Nil
      self.send("setErrorOptions:", Void, error_options.value)
    ensure
      Metal.keep_alive({self, error_options})
    end

    # -[MTLCommandBufferDescriptor logState]
    def log_state : LogState | Nil
      LogState.from_native(self.send("logState", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBufferDescriptor setLogState:]
    def log_state=(log_state : LogState | Nil) : Nil
      self.send("setLogState:", Void, (log_state ? log_state.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, log_state})
    end
  end

  class CommandBufferEncoderInfo < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLCommandBufferEncoderInfo label]
    def label : String
      Object.read_string(self.send("label", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBufferEncoderInfo debugSignposts]
    def debug_signposts : NativeArray(String)
      NativeArray(String).from_native(self.send("debugSignposts", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBufferEncoderInfo errorState]
    def error_state : CommandEncoderErrorState
      CommandEncoderErrorState.new(self.send("errorState", Int64))
    ensure
      Metal.keep_alive({self})
    end
  end

  class CommandBuffer < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLCommandBuffer enqueue]
    def enqueue : Nil
      self.send("enqueue", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer commit]
    def commit : Nil
      self.send("commit", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer addScheduledHandler:]
    def add_scheduled_handler(block : Block10) : Nil
      self.send("addScheduledHandler:", Void, block.to_unsafe)
    ensure
      Metal.keep_alive({self, block})
    end

    # -[MTLCommandBuffer presentDrawable:]
    def present_drawable(drawable : Drawable) : Nil
      self.send("presentDrawable:", Void, drawable.to_unsafe)
    ensure
      Metal.keep_alive({self, drawable})
    end

    # -[MTLCommandBuffer presentDrawable:atTime:]
    def present_drawable_at_time(drawable : Drawable, presentation_time : Float64) : Nil
      self.send("presentDrawable:atTime:", Void, drawable.to_unsafe, presentation_time)
    ensure
      Metal.keep_alive({self, drawable, presentation_time})
    end

    # -[MTLCommandBuffer presentDrawable:afterMinimumDuration:]
    def present_drawable_after_minimum_duration(drawable : Drawable, duration : Float64) : Nil
      self.send("presentDrawable:afterMinimumDuration:", Void, drawable.to_unsafe, duration)
    ensure
      Metal.keep_alive({self, drawable, duration})
    end

    # -[MTLCommandBuffer waitUntilScheduled]
    def wait_until_scheduled : Nil
      self.send("waitUntilScheduled", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer addCompletedHandler:]
    def add_completed_handler(block : Block10) : Nil
      self.send("addCompletedHandler:", Void, block.to_unsafe)
    ensure
      Metal.keep_alive({self, block})
    end

    # -[MTLCommandBuffer waitUntilCompleted]
    def wait_until_completed : Nil
      self.send("waitUntilCompleted", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer blitCommandEncoder]
    def blit_command_encoder : BlitCommandEncoder | Nil
      BlitCommandEncoder.from_native(self.send("blitCommandEncoder", Pointer(Void)), owned: false).tap { |encoder| encoder.try { |value| value.recording_owner = self } }
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer renderCommandEncoderWithDescriptor:]
    def render_command_encoder_with_descriptor(render_pass_descriptor : RenderPassDescriptor) : RenderCommandEncoder | Nil
      RenderCommandEncoder.from_native(self.send("renderCommandEncoderWithDescriptor:", Pointer(Void), render_pass_descriptor.to_unsafe), owned: false).tap { |encoder| encoder.try { |value| value.recording_owner = self } }
    ensure
      Metal.keep_alive({self, render_pass_descriptor})
    end

    # -[MTLCommandBuffer computeCommandEncoderWithDescriptor:]
    def compute_command_encoder_with_descriptor(compute_pass_descriptor : ComputePassDescriptor) : ComputeCommandEncoder | Nil
      ComputeCommandEncoder.from_native(self.send("computeCommandEncoderWithDescriptor:", Pointer(Void), compute_pass_descriptor.to_unsafe), owned: false).tap { |encoder| encoder.try { |value| value.recording_owner = self } }
    ensure
      Metal.keep_alive({self, compute_pass_descriptor})
    end

    # -[MTLCommandBuffer blitCommandEncoderWithDescriptor:]
    def blit_command_encoder_with_descriptor(blit_pass_descriptor : BlitPassDescriptor) : BlitCommandEncoder | Nil
      BlitCommandEncoder.from_native(self.send("blitCommandEncoderWithDescriptor:", Pointer(Void), blit_pass_descriptor.to_unsafe), owned: false).tap { |encoder| encoder.try { |value| value.recording_owner = self } }
    ensure
      Metal.keep_alive({self, blit_pass_descriptor})
    end

    # -[MTLCommandBuffer computeCommandEncoder]
    def compute_command_encoder : ComputeCommandEncoder | Nil
      ComputeCommandEncoder.from_native(self.send("computeCommandEncoder", Pointer(Void)), owned: false).tap { |encoder| encoder.try { |value| value.recording_owner = self } }
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer computeCommandEncoderWithDispatchType:]
    def compute_command_encoder_with_dispatch_type(dispatch_type : DispatchType) : ComputeCommandEncoder | Nil
      ComputeCommandEncoder.from_native(self.send("computeCommandEncoderWithDispatchType:", Pointer(Void), dispatch_type.value), owned: false).tap { |encoder| encoder.try { |value| value.recording_owner = self } }
    ensure
      Metal.keep_alive({self, dispatch_type})
    end

    # -[MTLCommandBuffer encodeWaitForEvent:value:]
    def encode_wait_for_event_value(event : Event, value : UInt64) : Nil
      self.send("encodeWaitForEvent:value:", Void, event.to_unsafe, value)
    ensure
      Metal.keep_alive({self, event, value})
    end

    # -[MTLCommandBuffer encodeSignalEvent:value:]
    def encode_signal_event_value(event : Event, value : UInt64) : Nil
      self.send("encodeSignalEvent:value:", Void, event.to_unsafe, value)
    ensure
      Metal.keep_alive({self, event, value})
    end

    # -[MTLCommandBuffer parallelRenderCommandEncoderWithDescriptor:]
    def parallel_render_command_encoder_with_descriptor(render_pass_descriptor : RenderPassDescriptor) : ParallelRenderCommandEncoder | Nil
      ParallelRenderCommandEncoder.from_native(self.send("parallelRenderCommandEncoderWithDescriptor:", Pointer(Void), render_pass_descriptor.to_unsafe), owned: false).tap { |encoder| encoder.try { |value| value.recording_owner = self } }
    ensure
      Metal.keep_alive({self, render_pass_descriptor})
    end

    # -[MTLCommandBuffer resourceStateCommandEncoder]
    def resource_state_command_encoder : ResourceStateCommandEncoder | Nil
      ResourceStateCommandEncoder.from_native(self.send("resourceStateCommandEncoder", Pointer(Void)), owned: false).tap { |encoder| encoder.try { |value| value.recording_owner = self } }
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer resourceStateCommandEncoderWithDescriptor:]
    def resource_state_command_encoder_with_descriptor(resource_state_pass_descriptor : ResourceStatePassDescriptor) : ResourceStateCommandEncoder | Nil
      ResourceStateCommandEncoder.from_native(self.send("resourceStateCommandEncoderWithDescriptor:", Pointer(Void), resource_state_pass_descriptor.to_unsafe), owned: false).tap { |encoder| encoder.try { |value| value.recording_owner = self } }
    ensure
      Metal.keep_alive({self, resource_state_pass_descriptor})
    end

    # -[MTLCommandBuffer accelerationStructureCommandEncoder]
    def acceleration_structure_command_encoder : AccelerationStructureCommandEncoder | Nil
      AccelerationStructureCommandEncoder.from_native(self.send("accelerationStructureCommandEncoder", Pointer(Void)), owned: false).tap { |encoder| encoder.try { |value| value.recording_owner = self } }
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer accelerationStructureCommandEncoderWithDescriptor:]
    def acceleration_structure_command_encoder_with_descriptor(descriptor : AccelerationStructurePassDescriptor) : AccelerationStructureCommandEncoder
      AccelerationStructureCommandEncoder.from_native(self.send("accelerationStructureCommandEncoderWithDescriptor:", Pointer(Void), descriptor.to_unsafe), owned: false).not_nil!.tap { |encoder| encoder.try { |value| value.recording_owner = self } }
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLCommandBuffer pushDebugGroup:]
    def push_debug_group(string : String) : Nil
      self.send("pushDebugGroup:", Void, Object.string_handle(string))
    ensure
      Metal.keep_alive({self, string})
    end

    # -[MTLCommandBuffer popDebugGroup]
    def pop_debug_group : Nil
      self.send("popDebugGroup", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer useResidencySet:]
    def use_residency_set(residency_set : ResidencySet) : Nil
      self.send("useResidencySet:", Void, residency_set.to_unsafe)
    ensure
      Metal.keep_alive({self, residency_set})
    end

    # -[MTLCommandBuffer useResidencySets:count:]
    def use_residency_sets_count(residency_sets : ObjectPointer(ResidencySet), count : UInt64) : Nil
      self.send("useResidencySets:count:", Void, residency_sets.to_unsafe, count)
    ensure
      Metal.keep_alive({self, residency_sets, count})
    end

    # -[MTLCommandBuffer device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer commandQueue]
    def command_queue : CommandQueue
      CommandQueue.from_native(self.send("commandQueue", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer retainedReferences]
    def retained_references : Bool
      self.send("retainedReferences", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer errorOptions]
    def error_options : CommandBufferErrorOption
      CommandBufferErrorOption.new(self.send("errorOptions", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLCommandBuffer kernelStartTime]
    def kernel_start_time : Float64
      self.send("kernelStartTime", Float64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer kernelEndTime]
    def kernel_end_time : Float64
      self.send("kernelEndTime", Float64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer logs]
    def logs : LogContainer
      LogContainer.from_native(self.send("logs", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer GPUStartTime]
    def gpu_start_time : Float64
      self.send("GPUStartTime", Float64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer GPUEndTime]
    def gpu_end_time : Float64
      self.send("GPUEndTime", Float64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer status]
    def status : CommandBufferStatus
      CommandBufferStatus.new(self.send("status", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandBuffer error]
    def error : NativeError | Nil
      NativeError.from_native(self.send("error", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end
  end

  class ComputePassSampleBufferAttachmentDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLComputePassSampleBufferAttachmentDescriptor"), owned: true)
    end

    # -[MTLComputePassSampleBufferAttachmentDescriptor sampleBuffer]
    def sample_buffer : CounterSampleBuffer | Nil
      CounterSampleBuffer.from_native(self.send("sampleBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePassSampleBufferAttachmentDescriptor setSampleBuffer:]
    def sample_buffer=(sample_buffer : CounterSampleBuffer | Nil) : Nil
      self.send("setSampleBuffer:", Void, (sample_buffer ? sample_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, sample_buffer})
    end

    # -[MTLComputePassSampleBufferAttachmentDescriptor startOfEncoderSampleIndex]
    def start_of_encoder_sample_index : UInt64
      self.send("startOfEncoderSampleIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePassSampleBufferAttachmentDescriptor setStartOfEncoderSampleIndex:]
    def start_of_encoder_sample_index=(start_of_encoder_sample_index : UInt64) : Nil
      self.send("setStartOfEncoderSampleIndex:", Void, start_of_encoder_sample_index)
    ensure
      Metal.keep_alive({self, start_of_encoder_sample_index})
    end

    # -[MTLComputePassSampleBufferAttachmentDescriptor endOfEncoderSampleIndex]
    def end_of_encoder_sample_index : UInt64
      self.send("endOfEncoderSampleIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePassSampleBufferAttachmentDescriptor setEndOfEncoderSampleIndex:]
    def end_of_encoder_sample_index=(end_of_encoder_sample_index : UInt64) : Nil
      self.send("setEndOfEncoderSampleIndex:", Void, end_of_encoder_sample_index)
    ensure
      Metal.keep_alive({self, end_of_encoder_sample_index})
    end
  end

  class ComputePassSampleBufferAttachmentDescriptorArray < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLComputePassSampleBufferAttachmentDescriptorArray"), owned: true)
    end

    # -[MTLComputePassSampleBufferAttachmentDescriptorArray objectAtIndexedSubscript:]
    def object_at_indexed_subscript(attachment_index : UInt64) : ComputePassSampleBufferAttachmentDescriptor
      ComputePassSampleBufferAttachmentDescriptor.from_native(self.send("objectAtIndexedSubscript:", Pointer(Void), attachment_index), owned: false).not_nil!
    ensure
      Metal.keep_alive({self, attachment_index})
    end

    # -[MTLComputePassSampleBufferAttachmentDescriptorArray setObject:atIndexedSubscript:]
    def set_object_at_indexed_subscript(attachment : ComputePassSampleBufferAttachmentDescriptor | Nil, attachment_index : UInt64) : Nil
      self.send("setObject:atIndexedSubscript:", Void, (attachment ? attachment.to_unsafe : Pointer(Void).null), attachment_index)
    ensure
      Metal.keep_alive({self, attachment, attachment_index})
    end
  end

  class ComputePassDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLComputePassDescriptor"), owned: true)
    end

    # +[MTLComputePassDescriptor computePassDescriptor]
    def self.compute_pass_descriptor : ComputePassDescriptor
      ComputePassDescriptor.from_native(Object.new(LibMetal.get_class("MTLComputePassDescriptor")).send("computePassDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLComputePassDescriptor dispatchType]
    def dispatch_type : DispatchType
      DispatchType.new(self.send("dispatchType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePassDescriptor setDispatchType:]
    def dispatch_type=(dispatch_type : DispatchType) : Nil
      self.send("setDispatchType:", Void, dispatch_type.value)
    ensure
      Metal.keep_alive({self, dispatch_type})
    end

    # -[MTLComputePassDescriptor sampleBufferAttachments]
    def sample_buffer_attachments : ComputePassSampleBufferAttachmentDescriptorArray
      ComputePassSampleBufferAttachmentDescriptorArray.from_native(self.send("sampleBufferAttachments", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end
  end

  class ComputeCommandEncoder < CommandEncoder
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLComputeCommandEncoder setComputePipelineState:]
    def set_compute_pipeline_state(state : ComputePipelineState) : Nil
      retain_encoded(state)
      self.send("setComputePipelineState:", Void, state.to_unsafe)
    ensure
      Metal.keep_alive({self, state})
    end

    # -[MTLComputeCommandEncoder setBytes:length:atIndex:]
    def set_bytes_length_at_index(bytes : Pointer(Void), length : UInt64, index : UInt64) : Nil
      self.send("setBytes:length:atIndex:", Void, bytes, length, index)
    ensure
      Metal.keep_alive({self, bytes, length, index})
    end

    # -[MTLComputeCommandEncoder setBuffer:offset:atIndex:]
    def set_buffer_offset_at_index(buffer : Buffer | Nil, offset : UInt64, index : UInt64) : Nil
      retain_encoded(buffer)
      self.send("setBuffer:offset:atIndex:", Void, (buffer ? buffer.to_unsafe : Pointer(Void).null), offset, index)
    ensure
      Metal.keep_alive({self, buffer, offset, index})
    end

    # -[MTLComputeCommandEncoder setBufferOffset:atIndex:]
    def set_buffer_offset_at_index(offset : UInt64, index : UInt64) : Nil
      self.send("setBufferOffset:atIndex:", Void, offset, index)
    ensure
      Metal.keep_alive({self, offset, index})
    end

    # -[MTLComputeCommandEncoder setBuffers:offsets:withRange:]
    def set_buffers_offsets_with_range(buffers : ObjectPointer(Buffer), offsets : Pointer(UInt64), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(buffers[index]) }
      self.send("setBuffers:offsets:withRange:", Void, buffers.to_unsafe, offsets, range)
    ensure
      Metal.keep_alive({self, buffers, offsets, range})
    end

    # -[MTLComputeCommandEncoder setBuffer:offset:attributeStride:atIndex:]
    def set_buffer_offset_attribute_stride_at_index(buffer : Buffer, offset : UInt64, stride : UInt64, index : UInt64) : Nil
      retain_encoded(buffer)
      self.send("setBuffer:offset:attributeStride:atIndex:", Void, buffer.to_unsafe, offset, stride, index)
    ensure
      Metal.keep_alive({self, buffer, offset, stride, index})
    end

    # -[MTLComputeCommandEncoder setBuffers:offsets:attributeStrides:withRange:]
    def set_buffers_offsets_attribute_strides_with_range(buffers : ObjectPointer(Buffer), offsets : Pointer(UInt64), strides : Pointer(UInt64), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(buffers[index]) }
      self.send("setBuffers:offsets:attributeStrides:withRange:", Void, buffers.to_unsafe, offsets, strides, range)
    ensure
      Metal.keep_alive({self, buffers, offsets, strides, range})
    end

    # -[MTLComputeCommandEncoder setBufferOffset:attributeStride:atIndex:]
    def set_buffer_offset_attribute_stride_at_index(offset : UInt64, stride : UInt64, index : UInt64) : Nil
      self.send("setBufferOffset:attributeStride:atIndex:", Void, offset, stride, index)
    ensure
      Metal.keep_alive({self, offset, stride, index})
    end

    # -[MTLComputeCommandEncoder setBytes:length:attributeStride:atIndex:]
    def set_bytes_length_attribute_stride_at_index(bytes : Pointer(Void), length : UInt64, stride : UInt64, index : UInt64) : Nil
      self.send("setBytes:length:attributeStride:atIndex:", Void, bytes, length, stride, index)
    ensure
      Metal.keep_alive({self, bytes, length, stride, index})
    end

    # -[MTLComputeCommandEncoder setVisibleFunctionTable:atBufferIndex:]
    def set_visible_function_table_at_buffer_index(visible_function_table : VisibleFunctionTable | Nil, buffer_index : UInt64) : Nil
      retain_encoded(visible_function_table)
      self.send("setVisibleFunctionTable:atBufferIndex:", Void, (visible_function_table ? visible_function_table.to_unsafe : Pointer(Void).null), buffer_index)
    ensure
      Metal.keep_alive({self, visible_function_table, buffer_index})
    end

    # -[MTLComputeCommandEncoder setVisibleFunctionTables:withBufferRange:]
    def set_visible_function_tables_with_buffer_range(visible_function_tables : ObjectPointer(VisibleFunctionTable), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(visible_function_tables[index]) }
      self.send("setVisibleFunctionTables:withBufferRange:", Void, visible_function_tables.to_unsafe, range)
    ensure
      Metal.keep_alive({self, visible_function_tables, range})
    end

    # -[MTLComputeCommandEncoder setIntersectionFunctionTable:atBufferIndex:]
    def set_intersection_function_table_at_buffer_index(intersection_function_table : IntersectionFunctionTable | Nil, buffer_index : UInt64) : Nil
      retain_encoded(intersection_function_table)
      self.send("setIntersectionFunctionTable:atBufferIndex:", Void, (intersection_function_table ? intersection_function_table.to_unsafe : Pointer(Void).null), buffer_index)
    ensure
      Metal.keep_alive({self, intersection_function_table, buffer_index})
    end

    # -[MTLComputeCommandEncoder setIntersectionFunctionTables:withBufferRange:]
    def set_intersection_function_tables_with_buffer_range(intersection_function_tables : ObjectPointer(IntersectionFunctionTable), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(intersection_function_tables[index]) }
      self.send("setIntersectionFunctionTables:withBufferRange:", Void, intersection_function_tables.to_unsafe, range)
    ensure
      Metal.keep_alive({self, intersection_function_tables, range})
    end

    # -[MTLComputeCommandEncoder setAccelerationStructure:atBufferIndex:]
    def set_acceleration_structure_at_buffer_index(acceleration_structure : AccelerationStructure | Nil, buffer_index : UInt64) : Nil
      retain_encoded(acceleration_structure)
      self.send("setAccelerationStructure:atBufferIndex:", Void, (acceleration_structure ? acceleration_structure.to_unsafe : Pointer(Void).null), buffer_index)
    ensure
      Metal.keep_alive({self, acceleration_structure, buffer_index})
    end

    # -[MTLComputeCommandEncoder setTexture:atIndex:]
    def set_texture_at_index(texture : Texture | Nil, index : UInt64) : Nil
      retain_encoded(texture)
      self.send("setTexture:atIndex:", Void, (texture ? texture.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, texture, index})
    end

    # -[MTLComputeCommandEncoder setTextures:withRange:]
    def set_textures_with_range(textures : ObjectPointer(Texture), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(textures[index]) }
      self.send("setTextures:withRange:", Void, textures.to_unsafe, range)
    ensure
      Metal.keep_alive({self, textures, range})
    end

    # -[MTLComputeCommandEncoder setSamplerState:atIndex:]
    def set_sampler_state_at_index(sampler : SamplerState | Nil, index : UInt64) : Nil
      retain_encoded(sampler)
      self.send("setSamplerState:atIndex:", Void, (sampler ? sampler.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, sampler, index})
    end

    # -[MTLComputeCommandEncoder setSamplerStates:withRange:]
    def set_sampler_states_with_range(samplers : ObjectPointer(SamplerState), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(samplers[index]) }
      self.send("setSamplerStates:withRange:", Void, samplers.to_unsafe, range)
    ensure
      Metal.keep_alive({self, samplers, range})
    end

    # -[MTLComputeCommandEncoder setSamplerState:lodMinClamp:lodMaxClamp:atIndex:]
    def set_sampler_state_lod_min_clamp_lod_max_clamp_at_index(sampler : SamplerState | Nil, lod_min_clamp : Float32, lod_max_clamp : Float32, index : UInt64) : Nil
      retain_encoded(sampler)
      self.send("setSamplerState:lodMinClamp:lodMaxClamp:atIndex:", Void, (sampler ? sampler.to_unsafe : Pointer(Void).null), lod_min_clamp, lod_max_clamp, index)
    ensure
      Metal.keep_alive({self, sampler, lod_min_clamp, lod_max_clamp, index})
    end

    # -[MTLComputeCommandEncoder setSamplerStates:lodMinClamps:lodMaxClamps:withRange:]
    def set_sampler_states_lod_min_clamps_lod_max_clamps_with_range(samplers : ObjectPointer(SamplerState), lod_min_clamps : Pointer(Float32), lod_max_clamps : Pointer(Float32), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(samplers[index]) }
      self.send("setSamplerStates:lodMinClamps:lodMaxClamps:withRange:", Void, samplers.to_unsafe, lod_min_clamps, lod_max_clamps, range)
    ensure
      Metal.keep_alive({self, samplers, lod_min_clamps, lod_max_clamps, range})
    end

    # -[MTLComputeCommandEncoder setThreadgroupMemoryLength:atIndex:]
    def set_threadgroup_memory_length_at_index(length : UInt64, index : UInt64) : Nil
      self.send("setThreadgroupMemoryLength:atIndex:", Void, length, index)
    ensure
      Metal.keep_alive({self, length, index})
    end

    # -[MTLComputeCommandEncoder setImageblockWidth:height:]
    def set_imageblock_width_height(width : UInt64, height : UInt64) : Nil
      self.send("setImageblockWidth:height:", Void, width, height)
    ensure
      Metal.keep_alive({self, width, height})
    end

    # -[MTLComputeCommandEncoder setStageInRegion:]
    def set_stage_in_region(region : LibMetal::Region) : Nil
      self.send("setStageInRegion:", Void, region)
    ensure
      Metal.keep_alive({self, region})
    end

    # -[MTLComputeCommandEncoder setStageInRegionWithIndirectBuffer:indirectBufferOffset:]
    def set_stage_in_region_with_indirect_buffer_indirect_buffer_offset(indirect_buffer : Buffer, indirect_buffer_offset : UInt64) : Nil
      retain_encoded(indirect_buffer)
      self.send("setStageInRegionWithIndirectBuffer:indirectBufferOffset:", Void, indirect_buffer.to_unsafe, indirect_buffer_offset)
    ensure
      Metal.keep_alive({self, indirect_buffer, indirect_buffer_offset})
    end

    # -[MTLComputeCommandEncoder dispatchThreadgroups:threadsPerThreadgroup:]
    def dispatch_threadgroups_threads_per_threadgroup(threadgroups_per_grid : LibMetal::Size, threads_per_threadgroup : LibMetal::Size) : Nil
      self.send("dispatchThreadgroups:threadsPerThreadgroup:", Void, threadgroups_per_grid, threads_per_threadgroup)
    ensure
      Metal.keep_alive({self, threadgroups_per_grid, threads_per_threadgroup})
    end

    # -[MTLComputeCommandEncoder dispatchThreadgroupsWithIndirectBuffer:indirectBufferOffset:threadsPerThreadgroup:]
    def dispatch_threadgroups_with_indirect_buffer_indirect_buffer_offset_threads_per_threadgroup(indirect_buffer : Buffer, indirect_buffer_offset : UInt64, threads_per_threadgroup : LibMetal::Size) : Nil
      retain_encoded(indirect_buffer)
      self.send("dispatchThreadgroupsWithIndirectBuffer:indirectBufferOffset:threadsPerThreadgroup:", Void, indirect_buffer.to_unsafe, indirect_buffer_offset, threads_per_threadgroup)
    ensure
      Metal.keep_alive({self, indirect_buffer, indirect_buffer_offset, threads_per_threadgroup})
    end

    # -[MTLComputeCommandEncoder dispatchThreads:threadsPerThreadgroup:]
    def dispatch_threads_threads_per_threadgroup(threads_per_grid : LibMetal::Size, threads_per_threadgroup : LibMetal::Size) : Nil
      self.send("dispatchThreads:threadsPerThreadgroup:", Void, threads_per_grid, threads_per_threadgroup)
    ensure
      Metal.keep_alive({self, threads_per_grid, threads_per_threadgroup})
    end

    # -[MTLComputeCommandEncoder updateFence:]
    def update_fence(fence : Fence) : Nil
      retain_encoded(fence)
      self.send("updateFence:", Void, fence.to_unsafe)
    ensure
      Metal.keep_alive({self, fence})
    end

    # -[MTLComputeCommandEncoder waitForFence:]
    def wait_for_fence(fence : Fence) : Nil
      retain_encoded(fence)
      self.send("waitForFence:", Void, fence.to_unsafe)
    ensure
      Metal.keep_alive({self, fence})
    end

    # -[MTLComputeCommandEncoder useResource:usage:]
    def use_resource_usage(resource : Resource, usage : ResourceUsage) : Nil
      retain_encoded(resource)
      self.send("useResource:usage:", Void, resource.to_unsafe, usage.value)
    ensure
      Metal.keep_alive({self, resource, usage})
    end

    # -[MTLComputeCommandEncoder useResources:count:usage:]
    def use_resources_count_usage(resources : ObjectPointer(Resource), count : UInt64, usage : ResourceUsage) : Nil
      count.times { |index| retain_encoded(resources[index]) }
      self.send("useResources:count:usage:", Void, resources.to_unsafe, count, usage.value)
    ensure
      Metal.keep_alive({self, resources, count, usage})
    end

    # -[MTLComputeCommandEncoder useHeap:]
    def use_heap(heap : Heap) : Nil
      retain_encoded(heap)
      self.send("useHeap:", Void, heap.to_unsafe)
    ensure
      Metal.keep_alive({self, heap})
    end

    # -[MTLComputeCommandEncoder useHeaps:count:]
    def use_heaps_count(heaps : ObjectPointer(Heap), count : UInt64) : Nil
      count.times { |index| retain_encoded(heaps[index]) }
      self.send("useHeaps:count:", Void, heaps.to_unsafe, count)
    ensure
      Metal.keep_alive({self, heaps, count})
    end

    # -[MTLComputeCommandEncoder executeCommandsInBuffer:withRange:]
    def execute_commands_in_buffer_with_range(indirect_command_buffer : IndirectCommandBuffer, execution_range : LibMetal::Range) : Nil
      retain_encoded(indirect_command_buffer)
      self.send("executeCommandsInBuffer:withRange:", Void, indirect_command_buffer.to_unsafe, execution_range)
    ensure
      Metal.keep_alive({self, indirect_command_buffer, execution_range})
    end

    # -[MTLComputeCommandEncoder executeCommandsInBuffer:indirectBuffer:indirectBufferOffset:]
    def execute_commands_in_buffer_indirect_buffer_indirect_buffer_offset(indirect_commandbuffer : IndirectCommandBuffer, indirect_range_buffer : Buffer, indirect_buffer_offset : UInt64) : Nil
      retain_encoded(indirect_commandbuffer)
      retain_encoded(indirect_range_buffer)
      self.send("executeCommandsInBuffer:indirectBuffer:indirectBufferOffset:", Void, indirect_commandbuffer.to_unsafe, indirect_range_buffer.to_unsafe, indirect_buffer_offset)
    ensure
      Metal.keep_alive({self, indirect_commandbuffer, indirect_range_buffer, indirect_buffer_offset})
    end

    # -[MTLComputeCommandEncoder memoryBarrierWithScope:]
    def memory_barrier_with_scope(scope : BarrierScope) : Nil
      self.send("memoryBarrierWithScope:", Void, scope.value)
    ensure
      Metal.keep_alive({self, scope})
    end

    # -[MTLComputeCommandEncoder memoryBarrierWithResources:count:]
    def memory_barrier_with_resources_count(resources : ObjectPointer(Resource), count : UInt64) : Nil
      count.times { |index| retain_encoded(resources[index]) }
      self.send("memoryBarrierWithResources:count:", Void, resources.to_unsafe, count)
    ensure
      Metal.keep_alive({self, resources, count})
    end

    # -[MTLComputeCommandEncoder sampleCountersInBuffer:atSampleIndex:withBarrier:]
    def sample_counters_in_buffer_at_sample_index_with_barrier(sample_buffer : CounterSampleBuffer, sample_index : UInt64, barrier : Bool) : Nil
      retain_encoded(sample_buffer)
      self.send("sampleCountersInBuffer:atSampleIndex:withBarrier:", Void, sample_buffer.to_unsafe, sample_index, barrier)
    ensure
      Metal.keep_alive({self, sample_buffer, sample_index, barrier})
    end

    # -[MTLComputeCommandEncoder dispatchType]
    def dispatch_type : DispatchType
      DispatchType.new(self.send("dispatchType", UInt64))
    ensure
      Metal.keep_alive({self})
    end
  end

  class CommandQueue < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLCommandQueue commandBuffer]
    def command_buffer : CommandBuffer | Nil
      CommandBuffer.from_native(self.send("commandBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandQueue commandBufferWithDescriptor:]
    def command_buffer_with_descriptor(descriptor : CommandBufferDescriptor) : CommandBuffer | Nil
      CommandBuffer.from_native(self.send("commandBufferWithDescriptor:", Pointer(Void), descriptor.to_unsafe), owned: false)
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLCommandQueue commandBufferWithUnretainedReferences]
    def command_buffer_with_unretained_references : CommandBuffer | Nil
      CommandBuffer.from_native(self.send("commandBufferWithUnretainedReferences", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandQueue insertDebugCaptureBoundary]
    def insert_debug_capture_boundary : Nil
      self.send("insertDebugCaptureBoundary", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandQueue addResidencySet:]
    def add_residency_set(residency_set : ResidencySet) : Nil
      self.send("addResidencySet:", Void, residency_set.to_unsafe)
    ensure
      Metal.keep_alive({self, residency_set})
    end

    # -[MTLCommandQueue addResidencySets:count:]
    def add_residency_sets_count(residency_sets : ObjectPointer(ResidencySet), count : UInt64) : Nil
      self.send("addResidencySets:count:", Void, residency_sets.to_unsafe, count)
    ensure
      Metal.keep_alive({self, residency_sets, count})
    end

    # -[MTLCommandQueue removeResidencySet:]
    def remove_residency_set(residency_set : ResidencySet) : Nil
      self.send("removeResidencySet:", Void, residency_set.to_unsafe)
    ensure
      Metal.keep_alive({self, residency_set})
    end

    # -[MTLCommandQueue removeResidencySets:count:]
    def remove_residency_sets_count(residency_sets : ObjectPointer(ResidencySet), count : UInt64) : Nil
      self.send("removeResidencySets:count:", Void, residency_sets.to_unsafe, count)
    ensure
      Metal.keep_alive({self, residency_sets, count})
    end

    # -[MTLCommandQueue label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandQueue setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLCommandQueue device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end
  end

  class CommandQueueDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLCommandQueueDescriptor"), owned: true)
    end

    # -[MTLCommandQueueDescriptor maxCommandBufferCount]
    def max_command_buffer_count : UInt64
      self.send("maxCommandBufferCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandQueueDescriptor setMaxCommandBufferCount:]
    def max_command_buffer_count=(max_command_buffer_count : UInt64) : Nil
      self.send("setMaxCommandBufferCount:", Void, max_command_buffer_count)
    ensure
      Metal.keep_alive({self, max_command_buffer_count})
    end

    # -[MTLCommandQueueDescriptor logState]
    def log_state : LogState | Nil
      LogState.from_native(self.send("logState", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCommandQueueDescriptor setLogState:]
    def log_state=(log_state : LogState | Nil) : Nil
      self.send("setLogState:", Void, (log_state ? log_state.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, log_state})
    end
  end

  class StencilDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLStencilDescriptor"), owned: true)
    end

    # -[MTLStencilDescriptor stencilCompareFunction]
    def stencil_compare_function : CompareFunction
      CompareFunction.new(self.send("stencilCompareFunction", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStencilDescriptor setStencilCompareFunction:]
    def stencil_compare_function=(stencil_compare_function : CompareFunction) : Nil
      self.send("setStencilCompareFunction:", Void, stencil_compare_function.value)
    ensure
      Metal.keep_alive({self, stencil_compare_function})
    end

    # -[MTLStencilDescriptor stencilFailureOperation]
    def stencil_failure_operation : StencilOperation
      StencilOperation.new(self.send("stencilFailureOperation", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStencilDescriptor setStencilFailureOperation:]
    def stencil_failure_operation=(stencil_failure_operation : StencilOperation) : Nil
      self.send("setStencilFailureOperation:", Void, stencil_failure_operation.value)
    ensure
      Metal.keep_alive({self, stencil_failure_operation})
    end

    # -[MTLStencilDescriptor depthFailureOperation]
    def depth_failure_operation : StencilOperation
      StencilOperation.new(self.send("depthFailureOperation", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStencilDescriptor setDepthFailureOperation:]
    def depth_failure_operation=(depth_failure_operation : StencilOperation) : Nil
      self.send("setDepthFailureOperation:", Void, depth_failure_operation.value)
    ensure
      Metal.keep_alive({self, depth_failure_operation})
    end

    # -[MTLStencilDescriptor depthStencilPassOperation]
    def depth_stencil_pass_operation : StencilOperation
      StencilOperation.new(self.send("depthStencilPassOperation", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStencilDescriptor setDepthStencilPassOperation:]
    def depth_stencil_pass_operation=(depth_stencil_pass_operation : StencilOperation) : Nil
      self.send("setDepthStencilPassOperation:", Void, depth_stencil_pass_operation.value)
    ensure
      Metal.keep_alive({self, depth_stencil_pass_operation})
    end

    # -[MTLStencilDescriptor readMask]
    def read_mask : UInt32
      self.send("readMask", UInt32)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStencilDescriptor setReadMask:]
    def read_mask=(read_mask : UInt32) : Nil
      self.send("setReadMask:", Void, read_mask)
    ensure
      Metal.keep_alive({self, read_mask})
    end

    # -[MTLStencilDescriptor writeMask]
    def write_mask : UInt32
      self.send("writeMask", UInt32)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStencilDescriptor setWriteMask:]
    def write_mask=(write_mask : UInt32) : Nil
      self.send("setWriteMask:", Void, write_mask)
    ensure
      Metal.keep_alive({self, write_mask})
    end
  end

  class DepthStencilDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLDepthStencilDescriptor"), owned: true)
    end

    # -[MTLDepthStencilDescriptor depthCompareFunction]
    def depth_compare_function : CompareFunction
      CompareFunction.new(self.send("depthCompareFunction", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDepthStencilDescriptor setDepthCompareFunction:]
    def depth_compare_function=(depth_compare_function : CompareFunction) : Nil
      self.send("setDepthCompareFunction:", Void, depth_compare_function.value)
    ensure
      Metal.keep_alive({self, depth_compare_function})
    end

    # -[MTLDepthStencilDescriptor isDepthWriteEnabled]
    def depth_write_enabled : Bool
      self.send("isDepthWriteEnabled", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDepthStencilDescriptor setDepthWriteEnabled:]
    def depth_write_enabled=(depth_write_enabled : Bool) : Nil
      self.send("setDepthWriteEnabled:", Void, depth_write_enabled)
    ensure
      Metal.keep_alive({self, depth_write_enabled})
    end

    # -[MTLDepthStencilDescriptor frontFaceStencil]
    def front_face_stencil : StencilDescriptor
      StencilDescriptor.from_native(self.send("frontFaceStencil", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDepthStencilDescriptor setFrontFaceStencil:]
    def front_face_stencil=(front_face_stencil : StencilDescriptor | Nil) : Nil
      self.send("setFrontFaceStencil:", Void, (front_face_stencil ? front_face_stencil.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, front_face_stencil})
    end

    # -[MTLDepthStencilDescriptor backFaceStencil]
    def back_face_stencil : StencilDescriptor
      StencilDescriptor.from_native(self.send("backFaceStencil", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDepthStencilDescriptor setBackFaceStencil:]
    def back_face_stencil=(back_face_stencil : StencilDescriptor | Nil) : Nil
      self.send("setBackFaceStencil:", Void, (back_face_stencil ? back_face_stencil.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, back_face_stencil})
    end

    # -[MTLDepthStencilDescriptor label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDepthStencilDescriptor setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end
  end

  class DepthStencilState < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLDepthStencilState label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDepthStencilState device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDepthStencilState gpuResourceID]
    def gpu_resource_id : LibMetal::ResourceID
      self.send("gpuResourceID", LibMetal::ResourceID)
    ensure
      Metal.keep_alive({self})
    end
  end

  class Drawable < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLDrawable present]
    def present : Nil
      self.send("present", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDrawable presentAtTime:]
    def present_at_time(presentation_time : Float64) : Nil
      self.send("presentAtTime:", Void, presentation_time)
    ensure
      Metal.keep_alive({self, presentation_time})
    end

    # -[MTLDrawable presentAfterMinimumDuration:]
    def present_after_minimum_duration(duration : Float64) : Nil
      self.send("presentAfterMinimumDuration:", Void, duration)
    ensure
      Metal.keep_alive({self, duration})
    end

    # -[MTLDrawable addPresentedHandler:]
    def add_presented_handler(block : Block11) : Nil
      self.send("addPresentedHandler:", Void, block.to_unsafe)
    ensure
      Metal.keep_alive({self, block})
    end

    # -[MTLDrawable presentedTime]
    def presented_time : Float64
      self.send("presentedTime", Float64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDrawable drawableID]
    def drawable_id : UInt64
      self.send("drawableID", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class VertexBufferLayoutDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLVertexBufferLayoutDescriptor"), owned: true)
    end

    # -[MTLVertexBufferLayoutDescriptor stride]
    def stride : UInt64
      self.send("stride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLVertexBufferLayoutDescriptor setStride:]
    def stride=(stride : UInt64) : Nil
      self.send("setStride:", Void, stride)
    ensure
      Metal.keep_alive({self, stride})
    end

    # -[MTLVertexBufferLayoutDescriptor stepFunction]
    def step_function : VertexStepFunction
      VertexStepFunction.new(self.send("stepFunction", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLVertexBufferLayoutDescriptor setStepFunction:]
    def step_function=(step_function : VertexStepFunction) : Nil
      self.send("setStepFunction:", Void, step_function.value)
    ensure
      Metal.keep_alive({self, step_function})
    end

    # -[MTLVertexBufferLayoutDescriptor stepRate]
    def step_rate : UInt64
      self.send("stepRate", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLVertexBufferLayoutDescriptor setStepRate:]
    def step_rate=(step_rate : UInt64) : Nil
      self.send("setStepRate:", Void, step_rate)
    ensure
      Metal.keep_alive({self, step_rate})
    end
  end

  class VertexBufferLayoutDescriptorArray < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLVertexBufferLayoutDescriptorArray"), owned: true)
    end

    # -[MTLVertexBufferLayoutDescriptorArray objectAtIndexedSubscript:]
    def object_at_indexed_subscript(index : UInt64) : VertexBufferLayoutDescriptor
      VertexBufferLayoutDescriptor.from_native(self.send("objectAtIndexedSubscript:", Pointer(Void), index), owned: false).not_nil!
    ensure
      Metal.keep_alive({self, index})
    end

    # -[MTLVertexBufferLayoutDescriptorArray setObject:atIndexedSubscript:]
    def set_object_at_indexed_subscript(buffer_desc : VertexBufferLayoutDescriptor | Nil, index : UInt64) : Nil
      self.send("setObject:atIndexedSubscript:", Void, (buffer_desc ? buffer_desc.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, buffer_desc, index})
    end
  end

  class VertexAttributeDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLVertexAttributeDescriptor"), owned: true)
    end

    # -[MTLVertexAttributeDescriptor format]
    def format : VertexFormat
      VertexFormat.new(self.send("format", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLVertexAttributeDescriptor setFormat:]
    def format=(format : VertexFormat) : Nil
      self.send("setFormat:", Void, format.value)
    ensure
      Metal.keep_alive({self, format})
    end

    # -[MTLVertexAttributeDescriptor offset]
    def offset : UInt64
      self.send("offset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLVertexAttributeDescriptor setOffset:]
    def offset=(offset : UInt64) : Nil
      self.send("setOffset:", Void, offset)
    ensure
      Metal.keep_alive({self, offset})
    end

    # -[MTLVertexAttributeDescriptor bufferIndex]
    def buffer_index : UInt64
      self.send("bufferIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLVertexAttributeDescriptor setBufferIndex:]
    def buffer_index=(buffer_index : UInt64) : Nil
      self.send("setBufferIndex:", Void, buffer_index)
    ensure
      Metal.keep_alive({self, buffer_index})
    end
  end

  class VertexAttributeDescriptorArray < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLVertexAttributeDescriptorArray"), owned: true)
    end

    # -[MTLVertexAttributeDescriptorArray objectAtIndexedSubscript:]
    def object_at_indexed_subscript(index : UInt64) : VertexAttributeDescriptor
      VertexAttributeDescriptor.from_native(self.send("objectAtIndexedSubscript:", Pointer(Void), index), owned: false).not_nil!
    ensure
      Metal.keep_alive({self, index})
    end

    # -[MTLVertexAttributeDescriptorArray setObject:atIndexedSubscript:]
    def set_object_at_indexed_subscript(attribute_desc : VertexAttributeDescriptor | Nil, index : UInt64) : Nil
      self.send("setObject:atIndexedSubscript:", Void, (attribute_desc ? attribute_desc.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, attribute_desc, index})
    end
  end

  class VertexDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLVertexDescriptor"), owned: true)
    end

    # +[MTLVertexDescriptor vertexDescriptor]
    def self.vertex_descriptor : VertexDescriptor
      VertexDescriptor.from_native(Object.new(LibMetal.get_class("MTLVertexDescriptor")).send("vertexDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLVertexDescriptor reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLVertexDescriptor layouts]
    def layouts : VertexBufferLayoutDescriptorArray
      VertexBufferLayoutDescriptorArray.from_native(self.send("layouts", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLVertexDescriptor attributes]
    def attributes : VertexAttributeDescriptorArray
      VertexAttributeDescriptorArray.from_native(self.send("attributes", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end
  end

  class BufferLayoutDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLBufferLayoutDescriptor"), owned: true)
    end

    # -[MTLBufferLayoutDescriptor stride]
    def stride : UInt64
      self.send("stride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBufferLayoutDescriptor setStride:]
    def stride=(stride : UInt64) : Nil
      self.send("setStride:", Void, stride)
    ensure
      Metal.keep_alive({self, stride})
    end

    # -[MTLBufferLayoutDescriptor stepFunction]
    def step_function : StepFunction
      StepFunction.new(self.send("stepFunction", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBufferLayoutDescriptor setStepFunction:]
    def step_function=(step_function : StepFunction) : Nil
      self.send("setStepFunction:", Void, step_function.value)
    ensure
      Metal.keep_alive({self, step_function})
    end

    # -[MTLBufferLayoutDescriptor stepRate]
    def step_rate : UInt64
      self.send("stepRate", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBufferLayoutDescriptor setStepRate:]
    def step_rate=(step_rate : UInt64) : Nil
      self.send("setStepRate:", Void, step_rate)
    ensure
      Metal.keep_alive({self, step_rate})
    end
  end

  class BufferLayoutDescriptorArray < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLBufferLayoutDescriptorArray"), owned: true)
    end

    # -[MTLBufferLayoutDescriptorArray objectAtIndexedSubscript:]
    def object_at_indexed_subscript(index : UInt64) : BufferLayoutDescriptor
      BufferLayoutDescriptor.from_native(self.send("objectAtIndexedSubscript:", Pointer(Void), index), owned: false).not_nil!
    ensure
      Metal.keep_alive({self, index})
    end

    # -[MTLBufferLayoutDescriptorArray setObject:atIndexedSubscript:]
    def set_object_at_indexed_subscript(buffer_desc : BufferLayoutDescriptor | Nil, index : UInt64) : Nil
      self.send("setObject:atIndexedSubscript:", Void, (buffer_desc ? buffer_desc.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, buffer_desc, index})
    end
  end

  class AttributeDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLAttributeDescriptor"), owned: true)
    end

    # -[MTLAttributeDescriptor format]
    def format : AttributeFormat
      AttributeFormat.new(self.send("format", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAttributeDescriptor setFormat:]
    def format=(format : AttributeFormat) : Nil
      self.send("setFormat:", Void, format.value)
    ensure
      Metal.keep_alive({self, format})
    end

    # -[MTLAttributeDescriptor offset]
    def offset : UInt64
      self.send("offset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAttributeDescriptor setOffset:]
    def offset=(offset : UInt64) : Nil
      self.send("setOffset:", Void, offset)
    ensure
      Metal.keep_alive({self, offset})
    end

    # -[MTLAttributeDescriptor bufferIndex]
    def buffer_index : UInt64
      self.send("bufferIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAttributeDescriptor setBufferIndex:]
    def buffer_index=(buffer_index : UInt64) : Nil
      self.send("setBufferIndex:", Void, buffer_index)
    ensure
      Metal.keep_alive({self, buffer_index})
    end
  end

  class AttributeDescriptorArray < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLAttributeDescriptorArray"), owned: true)
    end

    # -[MTLAttributeDescriptorArray objectAtIndexedSubscript:]
    def object_at_indexed_subscript(index : UInt64) : AttributeDescriptor
      AttributeDescriptor.from_native(self.send("objectAtIndexedSubscript:", Pointer(Void), index), owned: false).not_nil!
    ensure
      Metal.keep_alive({self, index})
    end

    # -[MTLAttributeDescriptorArray setObject:atIndexedSubscript:]
    def set_object_at_indexed_subscript(attribute_desc : AttributeDescriptor | Nil, index : UInt64) : Nil
      self.send("setObject:atIndexedSubscript:", Void, (attribute_desc ? attribute_desc.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, attribute_desc, index})
    end
  end

  class StageInputOutputDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLStageInputOutputDescriptor"), owned: true)
    end

    # +[MTLStageInputOutputDescriptor stageInputOutputDescriptor]
    def self.stage_input_output_descriptor : StageInputOutputDescriptor
      StageInputOutputDescriptor.from_native(Object.new(LibMetal.get_class("MTLStageInputOutputDescriptor")).send("stageInputOutputDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLStageInputOutputDescriptor reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStageInputOutputDescriptor layouts]
    def layouts : BufferLayoutDescriptorArray
      BufferLayoutDescriptorArray.from_native(self.send("layouts", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStageInputOutputDescriptor attributes]
    def attributes : AttributeDescriptorArray
      AttributeDescriptorArray.from_native(self.send("attributes", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStageInputOutputDescriptor indexType]
    def index_type : IndexType
      IndexType.new(self.send("indexType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStageInputOutputDescriptor setIndexType:]
    def index_type=(index_type : IndexType) : Nil
      self.send("setIndexType:", Void, index_type.value)
    ensure
      Metal.keep_alive({self, index_type})
    end

    # -[MTLStageInputOutputDescriptor indexBufferIndex]
    def index_buffer_index : UInt64
      self.send("indexBufferIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStageInputOutputDescriptor setIndexBufferIndex:]
    def index_buffer_index=(index_buffer_index : UInt64) : Nil
      self.send("setIndexBufferIndex:", Void, index_buffer_index)
    ensure
      Metal.keep_alive({self, index_buffer_index})
    end
  end

  class PipelineBufferDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLPipelineBufferDescriptor"), owned: true)
    end

    # -[MTLPipelineBufferDescriptor mutability]
    def mutability : Mutability
      Mutability.new(self.send("mutability", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLPipelineBufferDescriptor setMutability:]
    def mutability=(mutability : Mutability) : Nil
      self.send("setMutability:", Void, mutability.value)
    ensure
      Metal.keep_alive({self, mutability})
    end
  end

  class PipelineBufferDescriptorArray < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLPipelineBufferDescriptorArray"), owned: true)
    end

    # -[MTLPipelineBufferDescriptorArray objectAtIndexedSubscript:]
    def object_at_indexed_subscript(buffer_index : UInt64) : PipelineBufferDescriptor
      PipelineBufferDescriptor.from_native(self.send("objectAtIndexedSubscript:", Pointer(Void), buffer_index), owned: false).not_nil!
    ensure
      Metal.keep_alive({self, buffer_index})
    end

    # -[MTLPipelineBufferDescriptorArray setObject:atIndexedSubscript:]
    def set_object_at_indexed_subscript(buffer : PipelineBufferDescriptor | Nil, buffer_index : UInt64) : Nil
      self.send("setObject:atIndexedSubscript:", Void, (buffer ? buffer.to_unsafe : Pointer(Void).null), buffer_index)
    ensure
      Metal.keep_alive({self, buffer, buffer_index})
    end
  end

  class LinkedFunctions < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLLinkedFunctions"), owned: true)
    end

    # +[MTLLinkedFunctions linkedFunctions]
    def self.linked_functions : LinkedFunctions
      LinkedFunctions.from_native(Object.new(LibMetal.get_class("MTLLinkedFunctions")).send("linkedFunctions", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLLinkedFunctions functions]
    def functions : NativeArray(Function) | Nil
      NativeArray(Function).from_native(self.send("functions", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLLinkedFunctions setFunctions:]
    def functions=(functions : NativeArray(Function) | Nil) : Nil
      self.send("setFunctions:", Void, (functions ? functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, functions})
    end

    # -[MTLLinkedFunctions binaryFunctions]
    def binary_functions : NativeArray(Function) | Nil
      NativeArray(Function).from_native(self.send("binaryFunctions", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLLinkedFunctions setBinaryFunctions:]
    def binary_functions=(binary_functions : NativeArray(Function) | Nil) : Nil
      self.send("setBinaryFunctions:", Void, (binary_functions ? binary_functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, binary_functions})
    end

    # -[MTLLinkedFunctions groups]
    def groups : NativeDictionary(String, NativeArray(Function)) | Nil
      NativeDictionary(String, NativeArray(Function)).from_native(self.send("groups", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLLinkedFunctions setGroups:]
    def groups=(groups : NativeDictionary(String, NativeArray(Function)) | Nil) : Nil
      self.send("setGroups:", Void, (groups ? groups.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, groups})
    end

    # -[MTLLinkedFunctions privateFunctions]
    def private_functions : NativeArray(Function) | Nil
      NativeArray(Function).from_native(self.send("privateFunctions", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLLinkedFunctions setPrivateFunctions:]
    def private_functions=(private_functions : NativeArray(Function) | Nil) : Nil
      self.send("setPrivateFunctions:", Void, (private_functions ? private_functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, private_functions})
    end
  end

  class ComputePipelineReflection < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLComputePipelineReflection"), owned: true)
    end

    # -[MTLComputePipelineReflection bindings]
    def bindings : NativeArray(Binding)
      NativeArray(Binding).from_native(self.send("bindings", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineReflection arguments]
    def arguments : NativeArray(Argument)
      NativeArray(Argument).from_native(self.send("arguments", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end
  end

  class ComputePipelineDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLComputePipelineDescriptor"), owned: true)
    end

    # -[MTLComputePipelineDescriptor reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineDescriptor label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineDescriptor setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLComputePipelineDescriptor computeFunction]
    def compute_function : Function | Nil
      Function.from_native(self.send("computeFunction", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineDescriptor setComputeFunction:]
    def compute_function=(compute_function : Function | Nil) : Nil
      self.send("setComputeFunction:", Void, (compute_function ? compute_function.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, compute_function})
    end

    # -[MTLComputePipelineDescriptor threadGroupSizeIsMultipleOfThreadExecutionWidth]
    def thread_group_size_is_multiple_of_thread_execution_width : Bool
      self.send("threadGroupSizeIsMultipleOfThreadExecutionWidth", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineDescriptor setThreadGroupSizeIsMultipleOfThreadExecutionWidth:]
    def thread_group_size_is_multiple_of_thread_execution_width=(thread_group_size_is_multiple_of_thread_execution_width : Bool) : Nil
      self.send("setThreadGroupSizeIsMultipleOfThreadExecutionWidth:", Void, thread_group_size_is_multiple_of_thread_execution_width)
    ensure
      Metal.keep_alive({self, thread_group_size_is_multiple_of_thread_execution_width})
    end

    # -[MTLComputePipelineDescriptor maxTotalThreadsPerThreadgroup]
    def max_total_threads_per_threadgroup : UInt64
      self.send("maxTotalThreadsPerThreadgroup", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineDescriptor setMaxTotalThreadsPerThreadgroup:]
    def max_total_threads_per_threadgroup=(max_total_threads_per_threadgroup : UInt64) : Nil
      self.send("setMaxTotalThreadsPerThreadgroup:", Void, max_total_threads_per_threadgroup)
    ensure
      Metal.keep_alive({self, max_total_threads_per_threadgroup})
    end

    # -[MTLComputePipelineDescriptor stageInputDescriptor]
    def stage_input_descriptor : StageInputOutputDescriptor | Nil
      StageInputOutputDescriptor.from_native(self.send("stageInputDescriptor", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineDescriptor setStageInputDescriptor:]
    def stage_input_descriptor=(stage_input_descriptor : StageInputOutputDescriptor | Nil) : Nil
      self.send("setStageInputDescriptor:", Void, (stage_input_descriptor ? stage_input_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, stage_input_descriptor})
    end

    # -[MTLComputePipelineDescriptor buffers]
    def buffers : PipelineBufferDescriptorArray
      PipelineBufferDescriptorArray.from_native(self.send("buffers", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineDescriptor supportIndirectCommandBuffers]
    def support_indirect_command_buffers : Bool
      self.send("supportIndirectCommandBuffers", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineDescriptor setSupportIndirectCommandBuffers:]
    def support_indirect_command_buffers=(support_indirect_command_buffers : Bool) : Nil
      self.send("setSupportIndirectCommandBuffers:", Void, support_indirect_command_buffers)
    ensure
      Metal.keep_alive({self, support_indirect_command_buffers})
    end

    # -[MTLComputePipelineDescriptor insertLibraries]
    def insert_libraries : NativeArray(DynamicLibrary) | Nil
      NativeArray(DynamicLibrary).from_native(self.send("insertLibraries", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineDescriptor setInsertLibraries:]
    def insert_libraries=(insert_libraries : NativeArray(DynamicLibrary) | Nil) : Nil
      self.send("setInsertLibraries:", Void, (insert_libraries ? insert_libraries.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, insert_libraries})
    end

    # -[MTLComputePipelineDescriptor preloadedLibraries]
    def preloaded_libraries : NativeArray(DynamicLibrary)
      NativeArray(DynamicLibrary).from_native(self.send("preloadedLibraries", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineDescriptor setPreloadedLibraries:]
    def preloaded_libraries=(preloaded_libraries : NativeArray(DynamicLibrary)) : Nil
      self.send("setPreloadedLibraries:", Void, preloaded_libraries.to_unsafe)
    ensure
      Metal.keep_alive({self, preloaded_libraries})
    end

    # -[MTLComputePipelineDescriptor binaryArchives]
    def binary_archives : NativeArray(BinaryArchive) | Nil
      NativeArray(BinaryArchive).from_native(self.send("binaryArchives", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineDescriptor setBinaryArchives:]
    def binary_archives=(binary_archives : NativeArray(BinaryArchive) | Nil) : Nil
      self.send("setBinaryArchives:", Void, (binary_archives ? binary_archives.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, binary_archives})
    end

    # -[MTLComputePipelineDescriptor linkedFunctions]
    def linked_functions : LinkedFunctions | Nil
      LinkedFunctions.from_native(self.send("linkedFunctions", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineDescriptor setLinkedFunctions:]
    def linked_functions=(linked_functions : LinkedFunctions | Nil) : Nil
      self.send("setLinkedFunctions:", Void, (linked_functions ? linked_functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, linked_functions})
    end

    # -[MTLComputePipelineDescriptor supportAddingBinaryFunctions]
    def support_adding_binary_functions : Bool
      self.send("supportAddingBinaryFunctions", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineDescriptor setSupportAddingBinaryFunctions:]
    def support_adding_binary_functions=(support_adding_binary_functions : Bool) : Nil
      self.send("setSupportAddingBinaryFunctions:", Void, support_adding_binary_functions)
    ensure
      Metal.keep_alive({self, support_adding_binary_functions})
    end

    # -[MTLComputePipelineDescriptor maxCallStackDepth]
    def max_call_stack_depth : UInt64
      self.send("maxCallStackDepth", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineDescriptor setMaxCallStackDepth:]
    def max_call_stack_depth=(max_call_stack_depth : UInt64) : Nil
      self.send("setMaxCallStackDepth:", Void, max_call_stack_depth)
    ensure
      Metal.keep_alive({self, max_call_stack_depth})
    end

    # -[MTLComputePipelineDescriptor shaderValidation]
    def shader_validation : ShaderValidation
      ShaderValidation.new(self.send("shaderValidation", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineDescriptor setShaderValidation:]
    def shader_validation=(shader_validation : ShaderValidation) : Nil
      self.send("setShaderValidation:", Void, shader_validation.value)
    ensure
      Metal.keep_alive({self, shader_validation})
    end

    # -[MTLComputePipelineDescriptor requiredThreadsPerThreadgroup]
    def required_threads_per_threadgroup : LibMetal::Size
      self.send("requiredThreadsPerThreadgroup", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineDescriptor setRequiredThreadsPerThreadgroup:]
    def required_threads_per_threadgroup=(required_threads_per_threadgroup : LibMetal::Size) : Nil
      self.send("setRequiredThreadsPerThreadgroup:", Void, required_threads_per_threadgroup)
    ensure
      Metal.keep_alive({self, required_threads_per_threadgroup})
    end
  end

  class ComputePipelineState < Allocation
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLComputePipelineState functionHandleWithName:]
    def function_handle_with_name(name : String) : FunctionHandle | Nil
      FunctionHandle.from_native(self.send("functionHandleWithName:", Pointer(Void), Object.string_handle(name)), owned: false)
    ensure
      Metal.keep_alive({self, name})
    end

    # -[MTLComputePipelineState functionHandleWithBinaryFunction:]
    def function_handle_with_binary_function(function : Metal4BinaryFunction) : FunctionHandle | Nil
      FunctionHandle.from_native(self.send("functionHandleWithBinaryFunction:", Pointer(Void), function.to_unsafe), owned: false)
    ensure
      Metal.keep_alive({self, function})
    end

    # -[MTLComputePipelineState newComputePipelineStateWithBinaryFunctions:error:]
    def new_compute_pipeline_state_with_binary_functions_error(additional_binary_functions : NativeArray(Metal4BinaryFunction), error : ObjectPointer(NativeError)) : ComputePipelineState | Nil
      ComputePipelineState.from_native(self.send("newComputePipelineStateWithBinaryFunctions:error:", Pointer(Void), additional_binary_functions.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, additional_binary_functions, error})
    end

    # -[MTLComputePipelineState imageblockMemoryLengthForDimensions:]
    def imageblock_memory_length_for_dimensions(imageblock_dimensions : LibMetal::Size) : UInt64
      self.send("imageblockMemoryLengthForDimensions:", UInt64, imageblock_dimensions)
    ensure
      Metal.keep_alive({self, imageblock_dimensions})
    end

    # -[MTLComputePipelineState functionHandleWithFunction:]
    def function_handle_with_function(function : Function) : FunctionHandle | Nil
      FunctionHandle.from_native(self.send("functionHandleWithFunction:", Pointer(Void), function.to_unsafe), owned: false)
    ensure
      Metal.keep_alive({self, function})
    end

    # -[MTLComputePipelineState newComputePipelineStateWithAdditionalBinaryFunctions:error:]
    def new_compute_pipeline_state_with_additional_binary_functions_error(functions : NativeArray(Function), error : ObjectPointer(NativeError)) : ComputePipelineState | Nil
      ComputePipelineState.from_native(self.send("newComputePipelineStateWithAdditionalBinaryFunctions:error:", Pointer(Void), functions.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, functions, error})
    end

    # -[MTLComputePipelineState newVisibleFunctionTableWithDescriptor:]
    def new_visible_function_table_with_descriptor(descriptor : VisibleFunctionTableDescriptor) : VisibleFunctionTable | Nil
      VisibleFunctionTable.from_native(self.send("newVisibleFunctionTableWithDescriptor:", Pointer(Void), descriptor.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLComputePipelineState newIntersectionFunctionTableWithDescriptor:]
    def new_intersection_function_table_with_descriptor(descriptor : IntersectionFunctionTableDescriptor) : IntersectionFunctionTable | Nil
      IntersectionFunctionTable.from_native(self.send("newIntersectionFunctionTableWithDescriptor:", Pointer(Void), descriptor.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLComputePipelineState label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineState reflection]
    def reflection : ComputePipelineReflection | Nil
      ComputePipelineReflection.from_native(self.send("reflection", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineState device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineState maxTotalThreadsPerThreadgroup]
    def max_total_threads_per_threadgroup : UInt64
      self.send("maxTotalThreadsPerThreadgroup", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineState threadExecutionWidth]
    def thread_execution_width : UInt64
      self.send("threadExecutionWidth", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineState staticThreadgroupMemoryLength]
    def static_threadgroup_memory_length : UInt64
      self.send("staticThreadgroupMemoryLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineState supportIndirectCommandBuffers]
    def support_indirect_command_buffers : Bool
      self.send("supportIndirectCommandBuffers", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineState gpuResourceID]
    def gpu_resource_id : LibMetal::ResourceID
      self.send("gpuResourceID", LibMetal::ResourceID)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineState shaderValidation]
    def shader_validation : ShaderValidation
      ShaderValidation.new(self.send("shaderValidation", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLComputePipelineState requiredThreadsPerThreadgroup]
    def required_threads_per_threadgroup : LibMetal::Size
      self.send("requiredThreadsPerThreadgroup", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end
  end

  class RenderCommandEncoder < CommandEncoder
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLRenderCommandEncoder setRenderPipelineState:]
    def set_render_pipeline_state(pipeline_state : RenderPipelineState) : Nil
      retain_encoded(pipeline_state)
      self.send("setRenderPipelineState:", Void, pipeline_state.to_unsafe)
    ensure
      Metal.keep_alive({self, pipeline_state})
    end

    # -[MTLRenderCommandEncoder setVertexBytes:length:atIndex:]
    def set_vertex_bytes_length_at_index(bytes : Pointer(Void), length : UInt64, index : UInt64) : Nil
      self.send("setVertexBytes:length:atIndex:", Void, bytes, length, index)
    ensure
      Metal.keep_alive({self, bytes, length, index})
    end

    # -[MTLRenderCommandEncoder setVertexBuffer:offset:atIndex:]
    def set_vertex_buffer_offset_at_index(buffer : Buffer | Nil, offset : UInt64, index : UInt64) : Nil
      retain_encoded(buffer)
      self.send("setVertexBuffer:offset:atIndex:", Void, (buffer ? buffer.to_unsafe : Pointer(Void).null), offset, index)
    ensure
      Metal.keep_alive({self, buffer, offset, index})
    end

    # -[MTLRenderCommandEncoder setVertexBufferOffset:atIndex:]
    def set_vertex_buffer_offset_at_index(offset : UInt64, index : UInt64) : Nil
      self.send("setVertexBufferOffset:atIndex:", Void, offset, index)
    ensure
      Metal.keep_alive({self, offset, index})
    end

    # -[MTLRenderCommandEncoder setVertexBuffers:offsets:withRange:]
    def set_vertex_buffers_offsets_with_range(buffers : ObjectPointer(Buffer), offsets : Pointer(UInt64), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(buffers[index]) }
      self.send("setVertexBuffers:offsets:withRange:", Void, buffers.to_unsafe, offsets, range)
    ensure
      Metal.keep_alive({self, buffers, offsets, range})
    end

    # -[MTLRenderCommandEncoder setVertexBuffer:offset:attributeStride:atIndex:]
    def set_vertex_buffer_offset_attribute_stride_at_index(buffer : Buffer | Nil, offset : UInt64, stride : UInt64, index : UInt64) : Nil
      retain_encoded(buffer)
      self.send("setVertexBuffer:offset:attributeStride:atIndex:", Void, (buffer ? buffer.to_unsafe : Pointer(Void).null), offset, stride, index)
    ensure
      Metal.keep_alive({self, buffer, offset, stride, index})
    end

    # -[MTLRenderCommandEncoder setVertexBuffers:offsets:attributeStrides:withRange:]
    def set_vertex_buffers_offsets_attribute_strides_with_range(buffers : ObjectPointer(Buffer), offsets : Pointer(UInt64), strides : Pointer(UInt64), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(buffers[index]) }
      self.send("setVertexBuffers:offsets:attributeStrides:withRange:", Void, buffers.to_unsafe, offsets, strides, range)
    ensure
      Metal.keep_alive({self, buffers, offsets, strides, range})
    end

    # -[MTLRenderCommandEncoder setVertexBufferOffset:attributeStride:atIndex:]
    def set_vertex_buffer_offset_attribute_stride_at_index(offset : UInt64, stride : UInt64, index : UInt64) : Nil
      self.send("setVertexBufferOffset:attributeStride:atIndex:", Void, offset, stride, index)
    ensure
      Metal.keep_alive({self, offset, stride, index})
    end

    # -[MTLRenderCommandEncoder setVertexBytes:length:attributeStride:atIndex:]
    def set_vertex_bytes_length_attribute_stride_at_index(bytes : Pointer(Void), length : UInt64, stride : UInt64, index : UInt64) : Nil
      self.send("setVertexBytes:length:attributeStride:atIndex:", Void, bytes, length, stride, index)
    ensure
      Metal.keep_alive({self, bytes, length, stride, index})
    end

    # -[MTLRenderCommandEncoder setVertexTexture:atIndex:]
    def set_vertex_texture_at_index(texture : Texture | Nil, index : UInt64) : Nil
      retain_encoded(texture)
      self.send("setVertexTexture:atIndex:", Void, (texture ? texture.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, texture, index})
    end

    # -[MTLRenderCommandEncoder setVertexTextures:withRange:]
    def set_vertex_textures_with_range(textures : ObjectPointer(Texture), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(textures[index]) }
      self.send("setVertexTextures:withRange:", Void, textures.to_unsafe, range)
    ensure
      Metal.keep_alive({self, textures, range})
    end

    # -[MTLRenderCommandEncoder setVertexSamplerState:atIndex:]
    def set_vertex_sampler_state_at_index(sampler : SamplerState | Nil, index : UInt64) : Nil
      retain_encoded(sampler)
      self.send("setVertexSamplerState:atIndex:", Void, (sampler ? sampler.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, sampler, index})
    end

    # -[MTLRenderCommandEncoder setVertexSamplerStates:withRange:]
    def set_vertex_sampler_states_with_range(samplers : ObjectPointer(SamplerState), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(samplers[index]) }
      self.send("setVertexSamplerStates:withRange:", Void, samplers.to_unsafe, range)
    ensure
      Metal.keep_alive({self, samplers, range})
    end

    # -[MTLRenderCommandEncoder setVertexSamplerState:lodMinClamp:lodMaxClamp:atIndex:]
    def set_vertex_sampler_state_lod_min_clamp_lod_max_clamp_at_index(sampler : SamplerState | Nil, lod_min_clamp : Float32, lod_max_clamp : Float32, index : UInt64) : Nil
      retain_encoded(sampler)
      self.send("setVertexSamplerState:lodMinClamp:lodMaxClamp:atIndex:", Void, (sampler ? sampler.to_unsafe : Pointer(Void).null), lod_min_clamp, lod_max_clamp, index)
    ensure
      Metal.keep_alive({self, sampler, lod_min_clamp, lod_max_clamp, index})
    end

    # -[MTLRenderCommandEncoder setVertexSamplerStates:lodMinClamps:lodMaxClamps:withRange:]
    def set_vertex_sampler_states_lod_min_clamps_lod_max_clamps_with_range(samplers : ObjectPointer(SamplerState), lod_min_clamps : Pointer(Float32), lod_max_clamps : Pointer(Float32), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(samplers[index]) }
      self.send("setVertexSamplerStates:lodMinClamps:lodMaxClamps:withRange:", Void, samplers.to_unsafe, lod_min_clamps, lod_max_clamps, range)
    ensure
      Metal.keep_alive({self, samplers, lod_min_clamps, lod_max_clamps, range})
    end

    # -[MTLRenderCommandEncoder setVertexVisibleFunctionTable:atBufferIndex:]
    def set_vertex_visible_function_table_at_buffer_index(function_table : VisibleFunctionTable | Nil, buffer_index : UInt64) : Nil
      retain_encoded(function_table)
      self.send("setVertexVisibleFunctionTable:atBufferIndex:", Void, (function_table ? function_table.to_unsafe : Pointer(Void).null), buffer_index)
    ensure
      Metal.keep_alive({self, function_table, buffer_index})
    end

    # -[MTLRenderCommandEncoder setVertexVisibleFunctionTables:withBufferRange:]
    def set_vertex_visible_function_tables_with_buffer_range(function_tables : ObjectPointer(VisibleFunctionTable), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(function_tables[index]) }
      self.send("setVertexVisibleFunctionTables:withBufferRange:", Void, function_tables.to_unsafe, range)
    ensure
      Metal.keep_alive({self, function_tables, range})
    end

    # -[MTLRenderCommandEncoder setVertexIntersectionFunctionTable:atBufferIndex:]
    def set_vertex_intersection_function_table_at_buffer_index(intersection_function_table : IntersectionFunctionTable | Nil, buffer_index : UInt64) : Nil
      retain_encoded(intersection_function_table)
      self.send("setVertexIntersectionFunctionTable:atBufferIndex:", Void, (intersection_function_table ? intersection_function_table.to_unsafe : Pointer(Void).null), buffer_index)
    ensure
      Metal.keep_alive({self, intersection_function_table, buffer_index})
    end

    # -[MTLRenderCommandEncoder setVertexIntersectionFunctionTables:withBufferRange:]
    def set_vertex_intersection_function_tables_with_buffer_range(intersection_function_tables : ObjectPointer(IntersectionFunctionTable), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(intersection_function_tables[index]) }
      self.send("setVertexIntersectionFunctionTables:withBufferRange:", Void, intersection_function_tables.to_unsafe, range)
    ensure
      Metal.keep_alive({self, intersection_function_tables, range})
    end

    # -[MTLRenderCommandEncoder setVertexAccelerationStructure:atBufferIndex:]
    def set_vertex_acceleration_structure_at_buffer_index(acceleration_structure : AccelerationStructure | Nil, buffer_index : UInt64) : Nil
      retain_encoded(acceleration_structure)
      self.send("setVertexAccelerationStructure:atBufferIndex:", Void, (acceleration_structure ? acceleration_structure.to_unsafe : Pointer(Void).null), buffer_index)
    ensure
      Metal.keep_alive({self, acceleration_structure, buffer_index})
    end

    # -[MTLRenderCommandEncoder setViewport:]
    def set_viewport(viewport : LibMetal::Viewport) : Nil
      self.send("setViewport:", Void, viewport)
    ensure
      Metal.keep_alive({self, viewport})
    end

    # -[MTLRenderCommandEncoder setViewports:count:]
    def set_viewports_count(viewports : Pointer(LibMetal::Viewport), count : UInt64) : Nil
      self.send("setViewports:count:", Void, viewports, count)
    ensure
      Metal.keep_alive({self, viewports, count})
    end

    # -[MTLRenderCommandEncoder setFrontFacingWinding:]
    def set_front_facing_winding(front_facing_winding : Winding) : Nil
      self.send("setFrontFacingWinding:", Void, front_facing_winding.value)
    ensure
      Metal.keep_alive({self, front_facing_winding})
    end

    # -[MTLRenderCommandEncoder setVertexAmplificationCount:viewMappings:]
    def set_vertex_amplification_count_view_mappings(count : UInt64, view_mappings : Pointer(LibMetal::VertexAmplificationViewMapping)) : Nil
      self.send("setVertexAmplificationCount:viewMappings:", Void, count, view_mappings)
    ensure
      Metal.keep_alive({self, count, view_mappings})
    end

    # -[MTLRenderCommandEncoder setCullMode:]
    def set_cull_mode(cull_mode : CullMode) : Nil
      self.send("setCullMode:", Void, cull_mode.value)
    ensure
      Metal.keep_alive({self, cull_mode})
    end

    # -[MTLRenderCommandEncoder setDepthClipMode:]
    def set_depth_clip_mode(depth_clip_mode : DepthClipMode) : Nil
      self.send("setDepthClipMode:", Void, depth_clip_mode.value)
    ensure
      Metal.keep_alive({self, depth_clip_mode})
    end

    # -[MTLRenderCommandEncoder setDepthBias:slopeScale:clamp:]
    def set_depth_bias_slope_scale_clamp(depth_bias : Float32, slope_scale : Float32, clamp : Float32) : Nil
      self.send("setDepthBias:slopeScale:clamp:", Void, depth_bias, slope_scale, clamp)
    ensure
      Metal.keep_alive({self, depth_bias, slope_scale, clamp})
    end

    # -[MTLRenderCommandEncoder setDepthTestMinBound:maxBound:]
    def set_depth_test_min_bound_max_bound(min_bound : Float32, max_bound : Float32) : Nil
      self.send("setDepthTestMinBound:maxBound:", Void, min_bound, max_bound)
    ensure
      Metal.keep_alive({self, min_bound, max_bound})
    end

    # -[MTLRenderCommandEncoder setScissorRect:]
    def set_scissor_rect(rect : LibMetal::ScissorRect) : Nil
      self.send("setScissorRect:", Void, rect)
    ensure
      Metal.keep_alive({self, rect})
    end

    # -[MTLRenderCommandEncoder setScissorRects:count:]
    def set_scissor_rects_count(scissor_rects : Pointer(LibMetal::ScissorRect), count : UInt64) : Nil
      self.send("setScissorRects:count:", Void, scissor_rects, count)
    ensure
      Metal.keep_alive({self, scissor_rects, count})
    end

    # -[MTLRenderCommandEncoder setTriangleFillMode:]
    def set_triangle_fill_mode(fill_mode : TriangleFillMode) : Nil
      self.send("setTriangleFillMode:", Void, fill_mode.value)
    ensure
      Metal.keep_alive({self, fill_mode})
    end

    # -[MTLRenderCommandEncoder setFragmentBytes:length:atIndex:]
    def set_fragment_bytes_length_at_index(bytes : Pointer(Void), length : UInt64, index : UInt64) : Nil
      self.send("setFragmentBytes:length:atIndex:", Void, bytes, length, index)
    ensure
      Metal.keep_alive({self, bytes, length, index})
    end

    # -[MTLRenderCommandEncoder setFragmentBuffer:offset:atIndex:]
    def set_fragment_buffer_offset_at_index(buffer : Buffer | Nil, offset : UInt64, index : UInt64) : Nil
      retain_encoded(buffer)
      self.send("setFragmentBuffer:offset:atIndex:", Void, (buffer ? buffer.to_unsafe : Pointer(Void).null), offset, index)
    ensure
      Metal.keep_alive({self, buffer, offset, index})
    end

    # -[MTLRenderCommandEncoder setFragmentBufferOffset:atIndex:]
    def set_fragment_buffer_offset_at_index(offset : UInt64, index : UInt64) : Nil
      self.send("setFragmentBufferOffset:atIndex:", Void, offset, index)
    ensure
      Metal.keep_alive({self, offset, index})
    end

    # -[MTLRenderCommandEncoder setFragmentBuffers:offsets:withRange:]
    def set_fragment_buffers_offsets_with_range(buffers : ObjectPointer(Buffer), offsets : Pointer(UInt64), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(buffers[index]) }
      self.send("setFragmentBuffers:offsets:withRange:", Void, buffers.to_unsafe, offsets, range)
    ensure
      Metal.keep_alive({self, buffers, offsets, range})
    end

    # -[MTLRenderCommandEncoder setFragmentTexture:atIndex:]
    def set_fragment_texture_at_index(texture : Texture | Nil, index : UInt64) : Nil
      retain_encoded(texture)
      self.send("setFragmentTexture:atIndex:", Void, (texture ? texture.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, texture, index})
    end

    # -[MTLRenderCommandEncoder setFragmentTextures:withRange:]
    def set_fragment_textures_with_range(textures : ObjectPointer(Texture), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(textures[index]) }
      self.send("setFragmentTextures:withRange:", Void, textures.to_unsafe, range)
    ensure
      Metal.keep_alive({self, textures, range})
    end

    # -[MTLRenderCommandEncoder setFragmentSamplerState:atIndex:]
    def set_fragment_sampler_state_at_index(sampler : SamplerState | Nil, index : UInt64) : Nil
      retain_encoded(sampler)
      self.send("setFragmentSamplerState:atIndex:", Void, (sampler ? sampler.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, sampler, index})
    end

    # -[MTLRenderCommandEncoder setFragmentSamplerStates:withRange:]
    def set_fragment_sampler_states_with_range(samplers : ObjectPointer(SamplerState), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(samplers[index]) }
      self.send("setFragmentSamplerStates:withRange:", Void, samplers.to_unsafe, range)
    ensure
      Metal.keep_alive({self, samplers, range})
    end

    # -[MTLRenderCommandEncoder setFragmentSamplerState:lodMinClamp:lodMaxClamp:atIndex:]
    def set_fragment_sampler_state_lod_min_clamp_lod_max_clamp_at_index(sampler : SamplerState | Nil, lod_min_clamp : Float32, lod_max_clamp : Float32, index : UInt64) : Nil
      retain_encoded(sampler)
      self.send("setFragmentSamplerState:lodMinClamp:lodMaxClamp:atIndex:", Void, (sampler ? sampler.to_unsafe : Pointer(Void).null), lod_min_clamp, lod_max_clamp, index)
    ensure
      Metal.keep_alive({self, sampler, lod_min_clamp, lod_max_clamp, index})
    end

    # -[MTLRenderCommandEncoder setFragmentSamplerStates:lodMinClamps:lodMaxClamps:withRange:]
    def set_fragment_sampler_states_lod_min_clamps_lod_max_clamps_with_range(samplers : ObjectPointer(SamplerState), lod_min_clamps : Pointer(Float32), lod_max_clamps : Pointer(Float32), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(samplers[index]) }
      self.send("setFragmentSamplerStates:lodMinClamps:lodMaxClamps:withRange:", Void, samplers.to_unsafe, lod_min_clamps, lod_max_clamps, range)
    ensure
      Metal.keep_alive({self, samplers, lod_min_clamps, lod_max_clamps, range})
    end

    # -[MTLRenderCommandEncoder setFragmentVisibleFunctionTable:atBufferIndex:]
    def set_fragment_visible_function_table_at_buffer_index(function_table : VisibleFunctionTable | Nil, buffer_index : UInt64) : Nil
      retain_encoded(function_table)
      self.send("setFragmentVisibleFunctionTable:atBufferIndex:", Void, (function_table ? function_table.to_unsafe : Pointer(Void).null), buffer_index)
    ensure
      Metal.keep_alive({self, function_table, buffer_index})
    end

    # -[MTLRenderCommandEncoder setFragmentVisibleFunctionTables:withBufferRange:]
    def set_fragment_visible_function_tables_with_buffer_range(function_tables : ObjectPointer(VisibleFunctionTable), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(function_tables[index]) }
      self.send("setFragmentVisibleFunctionTables:withBufferRange:", Void, function_tables.to_unsafe, range)
    ensure
      Metal.keep_alive({self, function_tables, range})
    end

    # -[MTLRenderCommandEncoder setFragmentIntersectionFunctionTable:atBufferIndex:]
    def set_fragment_intersection_function_table_at_buffer_index(intersection_function_table : IntersectionFunctionTable | Nil, buffer_index : UInt64) : Nil
      retain_encoded(intersection_function_table)
      self.send("setFragmentIntersectionFunctionTable:atBufferIndex:", Void, (intersection_function_table ? intersection_function_table.to_unsafe : Pointer(Void).null), buffer_index)
    ensure
      Metal.keep_alive({self, intersection_function_table, buffer_index})
    end

    # -[MTLRenderCommandEncoder setFragmentIntersectionFunctionTables:withBufferRange:]
    def set_fragment_intersection_function_tables_with_buffer_range(intersection_function_tables : ObjectPointer(IntersectionFunctionTable), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(intersection_function_tables[index]) }
      self.send("setFragmentIntersectionFunctionTables:withBufferRange:", Void, intersection_function_tables.to_unsafe, range)
    ensure
      Metal.keep_alive({self, intersection_function_tables, range})
    end

    # -[MTLRenderCommandEncoder setFragmentAccelerationStructure:atBufferIndex:]
    def set_fragment_acceleration_structure_at_buffer_index(acceleration_structure : AccelerationStructure | Nil, buffer_index : UInt64) : Nil
      retain_encoded(acceleration_structure)
      self.send("setFragmentAccelerationStructure:atBufferIndex:", Void, (acceleration_structure ? acceleration_structure.to_unsafe : Pointer(Void).null), buffer_index)
    ensure
      Metal.keep_alive({self, acceleration_structure, buffer_index})
    end

    # -[MTLRenderCommandEncoder setBlendColorRed:green:blue:alpha:]
    def set_blend_color_red_green_blue_alpha(red : Float32, green : Float32, blue : Float32, alpha : Float32) : Nil
      self.send("setBlendColorRed:green:blue:alpha:", Void, red, green, blue, alpha)
    ensure
      Metal.keep_alive({self, red, green, blue, alpha})
    end

    # -[MTLRenderCommandEncoder setDepthStencilState:]
    def set_depth_stencil_state(depth_stencil_state : DepthStencilState | Nil) : Nil
      retain_encoded(depth_stencil_state)
      self.send("setDepthStencilState:", Void, (depth_stencil_state ? depth_stencil_state.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, depth_stencil_state})
    end

    # -[MTLRenderCommandEncoder setStencilReferenceValue:]
    def set_stencil_reference_value(reference_value : UInt32) : Nil
      self.send("setStencilReferenceValue:", Void, reference_value)
    ensure
      Metal.keep_alive({self, reference_value})
    end

    # -[MTLRenderCommandEncoder setStencilFrontReferenceValue:backReferenceValue:]
    def set_stencil_front_reference_value_back_reference_value(front_reference_value : UInt32, back_reference_value : UInt32) : Nil
      self.send("setStencilFrontReferenceValue:backReferenceValue:", Void, front_reference_value, back_reference_value)
    ensure
      Metal.keep_alive({self, front_reference_value, back_reference_value})
    end

    # -[MTLRenderCommandEncoder setVisibilityResultMode:offset:]
    def set_visibility_result_mode_offset(mode : VisibilityResultMode, offset : UInt64) : Nil
      self.send("setVisibilityResultMode:offset:", Void, mode.value, offset)
    ensure
      Metal.keep_alive({self, mode, offset})
    end

    # -[MTLRenderCommandEncoder setColorStoreAction:atIndex:]
    def set_color_store_action_at_index(store_action : StoreAction, color_attachment_index : UInt64) : Nil
      self.send("setColorStoreAction:atIndex:", Void, store_action.value, color_attachment_index)
    ensure
      Metal.keep_alive({self, store_action, color_attachment_index})
    end

    # -[MTLRenderCommandEncoder setDepthStoreAction:]
    def set_depth_store_action(store_action : StoreAction) : Nil
      self.send("setDepthStoreAction:", Void, store_action.value)
    ensure
      Metal.keep_alive({self, store_action})
    end

    # -[MTLRenderCommandEncoder setStencilStoreAction:]
    def set_stencil_store_action(store_action : StoreAction) : Nil
      self.send("setStencilStoreAction:", Void, store_action.value)
    ensure
      Metal.keep_alive({self, store_action})
    end

    # -[MTLRenderCommandEncoder setColorStoreActionOptions:atIndex:]
    def set_color_store_action_options_at_index(store_action_options : StoreActionOptions, color_attachment_index : UInt64) : Nil
      self.send("setColorStoreActionOptions:atIndex:", Void, store_action_options.value, color_attachment_index)
    ensure
      Metal.keep_alive({self, store_action_options, color_attachment_index})
    end

    # -[MTLRenderCommandEncoder setDepthStoreActionOptions:]
    def set_depth_store_action_options(store_action_options : StoreActionOptions) : Nil
      self.send("setDepthStoreActionOptions:", Void, store_action_options.value)
    ensure
      Metal.keep_alive({self, store_action_options})
    end

    # -[MTLRenderCommandEncoder setStencilStoreActionOptions:]
    def set_stencil_store_action_options(store_action_options : StoreActionOptions) : Nil
      self.send("setStencilStoreActionOptions:", Void, store_action_options.value)
    ensure
      Metal.keep_alive({self, store_action_options})
    end

    # -[MTLRenderCommandEncoder setObjectBytes:length:atIndex:]
    def set_object_bytes_length_at_index(bytes : Pointer(Void), length : UInt64, index : UInt64) : Nil
      self.send("setObjectBytes:length:atIndex:", Void, bytes, length, index)
    ensure
      Metal.keep_alive({self, bytes, length, index})
    end

    # -[MTLRenderCommandEncoder setObjectBuffer:offset:atIndex:]
    def set_object_buffer_offset_at_index(buffer : Buffer | Nil, offset : UInt64, index : UInt64) : Nil
      retain_encoded(buffer)
      self.send("setObjectBuffer:offset:atIndex:", Void, (buffer ? buffer.to_unsafe : Pointer(Void).null), offset, index)
    ensure
      Metal.keep_alive({self, buffer, offset, index})
    end

    # -[MTLRenderCommandEncoder setObjectBufferOffset:atIndex:]
    def set_object_buffer_offset_at_index(offset : UInt64, index : UInt64) : Nil
      self.send("setObjectBufferOffset:atIndex:", Void, offset, index)
    ensure
      Metal.keep_alive({self, offset, index})
    end

    # -[MTLRenderCommandEncoder setObjectBuffers:offsets:withRange:]
    def set_object_buffers_offsets_with_range(buffers : ObjectPointer(Buffer), offsets : Pointer(UInt64), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(buffers[index]) }
      self.send("setObjectBuffers:offsets:withRange:", Void, buffers.to_unsafe, offsets, range)
    ensure
      Metal.keep_alive({self, buffers, offsets, range})
    end

    # -[MTLRenderCommandEncoder setObjectTexture:atIndex:]
    def set_object_texture_at_index(texture : Texture | Nil, index : UInt64) : Nil
      retain_encoded(texture)
      self.send("setObjectTexture:atIndex:", Void, (texture ? texture.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, texture, index})
    end

    # -[MTLRenderCommandEncoder setObjectTextures:withRange:]
    def set_object_textures_with_range(textures : ObjectPointer(Texture), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(textures[index]) }
      self.send("setObjectTextures:withRange:", Void, textures.to_unsafe, range)
    ensure
      Metal.keep_alive({self, textures, range})
    end

    # -[MTLRenderCommandEncoder setObjectSamplerState:atIndex:]
    def set_object_sampler_state_at_index(sampler : SamplerState | Nil, index : UInt64) : Nil
      retain_encoded(sampler)
      self.send("setObjectSamplerState:atIndex:", Void, (sampler ? sampler.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, sampler, index})
    end

    # -[MTLRenderCommandEncoder setObjectSamplerStates:withRange:]
    def set_object_sampler_states_with_range(samplers : ObjectPointer(SamplerState), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(samplers[index]) }
      self.send("setObjectSamplerStates:withRange:", Void, samplers.to_unsafe, range)
    ensure
      Metal.keep_alive({self, samplers, range})
    end

    # -[MTLRenderCommandEncoder setObjectSamplerState:lodMinClamp:lodMaxClamp:atIndex:]
    def set_object_sampler_state_lod_min_clamp_lod_max_clamp_at_index(sampler : SamplerState | Nil, lod_min_clamp : Float32, lod_max_clamp : Float32, index : UInt64) : Nil
      retain_encoded(sampler)
      self.send("setObjectSamplerState:lodMinClamp:lodMaxClamp:atIndex:", Void, (sampler ? sampler.to_unsafe : Pointer(Void).null), lod_min_clamp, lod_max_clamp, index)
    ensure
      Metal.keep_alive({self, sampler, lod_min_clamp, lod_max_clamp, index})
    end

    # -[MTLRenderCommandEncoder setObjectSamplerStates:lodMinClamps:lodMaxClamps:withRange:]
    def set_object_sampler_states_lod_min_clamps_lod_max_clamps_with_range(samplers : ObjectPointer(SamplerState), lod_min_clamps : Pointer(Float32), lod_max_clamps : Pointer(Float32), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(samplers[index]) }
      self.send("setObjectSamplerStates:lodMinClamps:lodMaxClamps:withRange:", Void, samplers.to_unsafe, lod_min_clamps, lod_max_clamps, range)
    ensure
      Metal.keep_alive({self, samplers, lod_min_clamps, lod_max_clamps, range})
    end

    # -[MTLRenderCommandEncoder setObjectThreadgroupMemoryLength:atIndex:]
    def set_object_threadgroup_memory_length_at_index(length : UInt64, index : UInt64) : Nil
      self.send("setObjectThreadgroupMemoryLength:atIndex:", Void, length, index)
    ensure
      Metal.keep_alive({self, length, index})
    end

    # -[MTLRenderCommandEncoder setMeshBytes:length:atIndex:]
    def set_mesh_bytes_length_at_index(bytes : Pointer(Void), length : UInt64, index : UInt64) : Nil
      self.send("setMeshBytes:length:atIndex:", Void, bytes, length, index)
    ensure
      Metal.keep_alive({self, bytes, length, index})
    end

    # -[MTLRenderCommandEncoder setMeshBuffer:offset:atIndex:]
    def set_mesh_buffer_offset_at_index(buffer : Buffer | Nil, offset : UInt64, index : UInt64) : Nil
      retain_encoded(buffer)
      self.send("setMeshBuffer:offset:atIndex:", Void, (buffer ? buffer.to_unsafe : Pointer(Void).null), offset, index)
    ensure
      Metal.keep_alive({self, buffer, offset, index})
    end

    # -[MTLRenderCommandEncoder setMeshBufferOffset:atIndex:]
    def set_mesh_buffer_offset_at_index(offset : UInt64, index : UInt64) : Nil
      self.send("setMeshBufferOffset:atIndex:", Void, offset, index)
    ensure
      Metal.keep_alive({self, offset, index})
    end

    # -[MTLRenderCommandEncoder setMeshBuffers:offsets:withRange:]
    def set_mesh_buffers_offsets_with_range(buffers : ObjectPointer(Buffer), offsets : Pointer(UInt64), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(buffers[index]) }
      self.send("setMeshBuffers:offsets:withRange:", Void, buffers.to_unsafe, offsets, range)
    ensure
      Metal.keep_alive({self, buffers, offsets, range})
    end

    # -[MTLRenderCommandEncoder setMeshTexture:atIndex:]
    def set_mesh_texture_at_index(texture : Texture | Nil, index : UInt64) : Nil
      retain_encoded(texture)
      self.send("setMeshTexture:atIndex:", Void, (texture ? texture.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, texture, index})
    end

    # -[MTLRenderCommandEncoder setMeshTextures:withRange:]
    def set_mesh_textures_with_range(textures : ObjectPointer(Texture), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(textures[index]) }
      self.send("setMeshTextures:withRange:", Void, textures.to_unsafe, range)
    ensure
      Metal.keep_alive({self, textures, range})
    end

    # -[MTLRenderCommandEncoder setMeshSamplerState:atIndex:]
    def set_mesh_sampler_state_at_index(sampler : SamplerState | Nil, index : UInt64) : Nil
      retain_encoded(sampler)
      self.send("setMeshSamplerState:atIndex:", Void, (sampler ? sampler.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, sampler, index})
    end

    # -[MTLRenderCommandEncoder setMeshSamplerStates:withRange:]
    def set_mesh_sampler_states_with_range(samplers : ObjectPointer(SamplerState), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(samplers[index]) }
      self.send("setMeshSamplerStates:withRange:", Void, samplers.to_unsafe, range)
    ensure
      Metal.keep_alive({self, samplers, range})
    end

    # -[MTLRenderCommandEncoder setMeshSamplerState:lodMinClamp:lodMaxClamp:atIndex:]
    def set_mesh_sampler_state_lod_min_clamp_lod_max_clamp_at_index(sampler : SamplerState | Nil, lod_min_clamp : Float32, lod_max_clamp : Float32, index : UInt64) : Nil
      retain_encoded(sampler)
      self.send("setMeshSamplerState:lodMinClamp:lodMaxClamp:atIndex:", Void, (sampler ? sampler.to_unsafe : Pointer(Void).null), lod_min_clamp, lod_max_clamp, index)
    ensure
      Metal.keep_alive({self, sampler, lod_min_clamp, lod_max_clamp, index})
    end

    # -[MTLRenderCommandEncoder setMeshSamplerStates:lodMinClamps:lodMaxClamps:withRange:]
    def set_mesh_sampler_states_lod_min_clamps_lod_max_clamps_with_range(samplers : ObjectPointer(SamplerState), lod_min_clamps : Pointer(Float32), lod_max_clamps : Pointer(Float32), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(samplers[index]) }
      self.send("setMeshSamplerStates:lodMinClamps:lodMaxClamps:withRange:", Void, samplers.to_unsafe, lod_min_clamps, lod_max_clamps, range)
    ensure
      Metal.keep_alive({self, samplers, lod_min_clamps, lod_max_clamps, range})
    end

    # -[MTLRenderCommandEncoder drawMeshThreadgroups:threadsPerObjectThreadgroup:threadsPerMeshThreadgroup:]
    def draw_mesh_threadgroups_threads_per_object_threadgroup_threads_per_mesh_threadgroup(threadgroups_per_grid : LibMetal::Size, threads_per_object_threadgroup : LibMetal::Size, threads_per_mesh_threadgroup : LibMetal::Size) : Nil
      self.send("drawMeshThreadgroups:threadsPerObjectThreadgroup:threadsPerMeshThreadgroup:", Void, threadgroups_per_grid, threads_per_object_threadgroup, threads_per_mesh_threadgroup)
    ensure
      Metal.keep_alive({self, threadgroups_per_grid, threads_per_object_threadgroup, threads_per_mesh_threadgroup})
    end

    # -[MTLRenderCommandEncoder drawMeshThreads:threadsPerObjectThreadgroup:threadsPerMeshThreadgroup:]
    def draw_mesh_threads_threads_per_object_threadgroup_threads_per_mesh_threadgroup(threads_per_grid : LibMetal::Size, threads_per_object_threadgroup : LibMetal::Size, threads_per_mesh_threadgroup : LibMetal::Size) : Nil
      self.send("drawMeshThreads:threadsPerObjectThreadgroup:threadsPerMeshThreadgroup:", Void, threads_per_grid, threads_per_object_threadgroup, threads_per_mesh_threadgroup)
    ensure
      Metal.keep_alive({self, threads_per_grid, threads_per_object_threadgroup, threads_per_mesh_threadgroup})
    end

    # -[MTLRenderCommandEncoder drawMeshThreadgroupsWithIndirectBuffer:indirectBufferOffset:threadsPerObjectThreadgroup:threadsPerMeshThreadgroup:]
    def draw_mesh_threadgroups_with_indirect_buffer_indirect_buffer_offset_threads_per_object_threadgroup_threads_per_mesh_threadgroup(indirect_buffer : Buffer, indirect_buffer_offset : UInt64, threads_per_object_threadgroup : LibMetal::Size, threads_per_mesh_threadgroup : LibMetal::Size) : Nil
      retain_encoded(indirect_buffer)
      self.send("drawMeshThreadgroupsWithIndirectBuffer:indirectBufferOffset:threadsPerObjectThreadgroup:threadsPerMeshThreadgroup:", Void, indirect_buffer.to_unsafe, indirect_buffer_offset, threads_per_object_threadgroup, threads_per_mesh_threadgroup)
    ensure
      Metal.keep_alive({self, indirect_buffer, indirect_buffer_offset, threads_per_object_threadgroup, threads_per_mesh_threadgroup})
    end

    # -[MTLRenderCommandEncoder drawPrimitives:vertexStart:vertexCount:instanceCount:]
    def draw_primitives_vertex_start_vertex_count_instance_count(primitive_type : PrimitiveType, vertex_start : UInt64, vertex_count : UInt64, instance_count : UInt64) : Nil
      self.send("drawPrimitives:vertexStart:vertexCount:instanceCount:", Void, primitive_type.value, vertex_start, vertex_count, instance_count)
    ensure
      Metal.keep_alive({self, primitive_type, vertex_start, vertex_count, instance_count})
    end

    # -[MTLRenderCommandEncoder drawPrimitives:vertexStart:vertexCount:]
    def draw_primitives_vertex_start_vertex_count(primitive_type : PrimitiveType, vertex_start : UInt64, vertex_count : UInt64) : Nil
      self.send("drawPrimitives:vertexStart:vertexCount:", Void, primitive_type.value, vertex_start, vertex_count)
    ensure
      Metal.keep_alive({self, primitive_type, vertex_start, vertex_count})
    end

    # -[MTLRenderCommandEncoder drawIndexedPrimitives:indexCount:indexType:indexBuffer:indexBufferOffset:instanceCount:]
    def draw_indexed_primitives_index_count_index_type_index_buffer_index_buffer_offset_instance_count(primitive_type : PrimitiveType, index_count : UInt64, index_type : IndexType, index_buffer : Buffer, index_buffer_offset : UInt64, instance_count : UInt64) : Nil
      retain_encoded(index_buffer)
      self.send("drawIndexedPrimitives:indexCount:indexType:indexBuffer:indexBufferOffset:instanceCount:", Void, primitive_type.value, index_count, index_type.value, index_buffer.to_unsafe, index_buffer_offset, instance_count)
    ensure
      Metal.keep_alive({self, primitive_type, index_count, index_type, index_buffer, index_buffer_offset, instance_count})
    end

    # -[MTLRenderCommandEncoder drawIndexedPrimitives:indexCount:indexType:indexBuffer:indexBufferOffset:]
    def draw_indexed_primitives_index_count_index_type_index_buffer_index_buffer_offset(primitive_type : PrimitiveType, index_count : UInt64, index_type : IndexType, index_buffer : Buffer, index_buffer_offset : UInt64) : Nil
      retain_encoded(index_buffer)
      self.send("drawIndexedPrimitives:indexCount:indexType:indexBuffer:indexBufferOffset:", Void, primitive_type.value, index_count, index_type.value, index_buffer.to_unsafe, index_buffer_offset)
    ensure
      Metal.keep_alive({self, primitive_type, index_count, index_type, index_buffer, index_buffer_offset})
    end

    # -[MTLRenderCommandEncoder drawPrimitives:vertexStart:vertexCount:instanceCount:baseInstance:]
    def draw_primitives_vertex_start_vertex_count_instance_count_base_instance(primitive_type : PrimitiveType, vertex_start : UInt64, vertex_count : UInt64, instance_count : UInt64, base_instance : UInt64) : Nil
      self.send("drawPrimitives:vertexStart:vertexCount:instanceCount:baseInstance:", Void, primitive_type.value, vertex_start, vertex_count, instance_count, base_instance)
    ensure
      Metal.keep_alive({self, primitive_type, vertex_start, vertex_count, instance_count, base_instance})
    end

    # -[MTLRenderCommandEncoder drawIndexedPrimitives:indexCount:indexType:indexBuffer:indexBufferOffset:instanceCount:baseVertex:baseInstance:]
    def draw_indexed_primitives_index_count_index_type_index_buffer_index_buffer_offset_instance_count_base_vertex_base_instance(primitive_type : PrimitiveType, index_count : UInt64, index_type : IndexType, index_buffer : Buffer, index_buffer_offset : UInt64, instance_count : UInt64, base_vertex : Int64, base_instance : UInt64) : Nil
      retain_encoded(index_buffer)
      self.send("drawIndexedPrimitives:indexCount:indexType:indexBuffer:indexBufferOffset:instanceCount:baseVertex:baseInstance:", Void, primitive_type.value, index_count, index_type.value, index_buffer.to_unsafe, index_buffer_offset, instance_count, base_vertex, base_instance)
    ensure
      Metal.keep_alive({self, primitive_type, index_count, index_type, index_buffer, index_buffer_offset, instance_count, base_vertex, base_instance})
    end

    # -[MTLRenderCommandEncoder drawPrimitives:indirectBuffer:indirectBufferOffset:]
    def draw_primitives_indirect_buffer_indirect_buffer_offset(primitive_type : PrimitiveType, indirect_buffer : Buffer, indirect_buffer_offset : UInt64) : Nil
      retain_encoded(indirect_buffer)
      self.send("drawPrimitives:indirectBuffer:indirectBufferOffset:", Void, primitive_type.value, indirect_buffer.to_unsafe, indirect_buffer_offset)
    ensure
      Metal.keep_alive({self, primitive_type, indirect_buffer, indirect_buffer_offset})
    end

    # -[MTLRenderCommandEncoder drawIndexedPrimitives:indexType:indexBuffer:indexBufferOffset:indirectBuffer:indirectBufferOffset:]
    def draw_indexed_primitives_index_type_index_buffer_index_buffer_offset_indirect_buffer_indirect_buffer_offset(primitive_type : PrimitiveType, index_type : IndexType, index_buffer : Buffer, index_buffer_offset : UInt64, indirect_buffer : Buffer, indirect_buffer_offset : UInt64) : Nil
      retain_encoded(index_buffer)
      retain_encoded(indirect_buffer)
      self.send("drawIndexedPrimitives:indexType:indexBuffer:indexBufferOffset:indirectBuffer:indirectBufferOffset:", Void, primitive_type.value, index_type.value, index_buffer.to_unsafe, index_buffer_offset, indirect_buffer.to_unsafe, indirect_buffer_offset)
    ensure
      Metal.keep_alive({self, primitive_type, index_type, index_buffer, index_buffer_offset, indirect_buffer, indirect_buffer_offset})
    end

    # -[MTLRenderCommandEncoder textureBarrier]
    def texture_barrier : Nil
      self.send("textureBarrier", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderCommandEncoder updateFence:afterStages:]
    def update_fence_after_stages(fence : Fence, stages : RenderStages) : Nil
      retain_encoded(fence)
      self.send("updateFence:afterStages:", Void, fence.to_unsafe, stages.value)
    ensure
      Metal.keep_alive({self, fence, stages})
    end

    # -[MTLRenderCommandEncoder waitForFence:beforeStages:]
    def wait_for_fence_before_stages(fence : Fence, stages : RenderStages) : Nil
      retain_encoded(fence)
      self.send("waitForFence:beforeStages:", Void, fence.to_unsafe, stages.value)
    ensure
      Metal.keep_alive({self, fence, stages})
    end

    # -[MTLRenderCommandEncoder setTessellationFactorBuffer:offset:instanceStride:]
    def set_tessellation_factor_buffer_offset_instance_stride(buffer : Buffer | Nil, offset : UInt64, instance_stride : UInt64) : Nil
      retain_encoded(buffer)
      self.send("setTessellationFactorBuffer:offset:instanceStride:", Void, (buffer ? buffer.to_unsafe : Pointer(Void).null), offset, instance_stride)
    ensure
      Metal.keep_alive({self, buffer, offset, instance_stride})
    end

    # -[MTLRenderCommandEncoder setTessellationFactorScale:]
    def set_tessellation_factor_scale(scale : Float32) : Nil
      self.send("setTessellationFactorScale:", Void, scale)
    ensure
      Metal.keep_alive({self, scale})
    end

    # -[MTLRenderCommandEncoder drawPatches:patchStart:patchCount:patchIndexBuffer:patchIndexBufferOffset:instanceCount:baseInstance:]
    def draw_patches_patch_start_patch_count_patch_index_buffer_patch_index_buffer_offset_instance_count_base_instance(number_of_patch_control_points : UInt64, patch_start : UInt64, patch_count : UInt64, patch_index_buffer : Buffer | Nil, patch_index_buffer_offset : UInt64, instance_count : UInt64, base_instance : UInt64) : Nil
      retain_encoded(patch_index_buffer)
      self.send("drawPatches:patchStart:patchCount:patchIndexBuffer:patchIndexBufferOffset:instanceCount:baseInstance:", Void, number_of_patch_control_points, patch_start, patch_count, (patch_index_buffer ? patch_index_buffer.to_unsafe : Pointer(Void).null), patch_index_buffer_offset, instance_count, base_instance)
    ensure
      Metal.keep_alive({self, number_of_patch_control_points, patch_start, patch_count, patch_index_buffer, patch_index_buffer_offset, instance_count, base_instance})
    end

    # -[MTLRenderCommandEncoder drawPatches:patchIndexBuffer:patchIndexBufferOffset:indirectBuffer:indirectBufferOffset:]
    def draw_patches_patch_index_buffer_patch_index_buffer_offset_indirect_buffer_indirect_buffer_offset(number_of_patch_control_points : UInt64, patch_index_buffer : Buffer | Nil, patch_index_buffer_offset : UInt64, indirect_buffer : Buffer, indirect_buffer_offset : UInt64) : Nil
      retain_encoded(patch_index_buffer)
      retain_encoded(indirect_buffer)
      self.send("drawPatches:patchIndexBuffer:patchIndexBufferOffset:indirectBuffer:indirectBufferOffset:", Void, number_of_patch_control_points, (patch_index_buffer ? patch_index_buffer.to_unsafe : Pointer(Void).null), patch_index_buffer_offset, indirect_buffer.to_unsafe, indirect_buffer_offset)
    ensure
      Metal.keep_alive({self, number_of_patch_control_points, patch_index_buffer, patch_index_buffer_offset, indirect_buffer, indirect_buffer_offset})
    end

    # -[MTLRenderCommandEncoder drawIndexedPatches:patchStart:patchCount:patchIndexBuffer:patchIndexBufferOffset:controlPointIndexBuffer:controlPointIndexBufferOffset:instanceCount:baseInstance:]
    def draw_indexed_patches_patch_start_patch_count_patch_index_buffer_patch_index_buffer_offset_control_point_index_buffer_control_point_index_buffer_offset_instance_count_base_instance(number_of_patch_control_points : UInt64, patch_start : UInt64, patch_count : UInt64, patch_index_buffer : Buffer | Nil, patch_index_buffer_offset : UInt64, control_point_index_buffer : Buffer, control_point_index_buffer_offset : UInt64, instance_count : UInt64, base_instance : UInt64) : Nil
      retain_encoded(patch_index_buffer)
      retain_encoded(control_point_index_buffer)
      self.send("drawIndexedPatches:patchStart:patchCount:patchIndexBuffer:patchIndexBufferOffset:controlPointIndexBuffer:controlPointIndexBufferOffset:instanceCount:baseInstance:", Void, number_of_patch_control_points, patch_start, patch_count, (patch_index_buffer ? patch_index_buffer.to_unsafe : Pointer(Void).null), patch_index_buffer_offset, control_point_index_buffer.to_unsafe, control_point_index_buffer_offset, instance_count, base_instance)
    ensure
      Metal.keep_alive({self, number_of_patch_control_points, patch_start, patch_count, patch_index_buffer, patch_index_buffer_offset, control_point_index_buffer, control_point_index_buffer_offset, instance_count, base_instance})
    end

    # -[MTLRenderCommandEncoder drawIndexedPatches:patchIndexBuffer:patchIndexBufferOffset:controlPointIndexBuffer:controlPointIndexBufferOffset:indirectBuffer:indirectBufferOffset:]
    def draw_indexed_patches_patch_index_buffer_patch_index_buffer_offset_control_point_index_buffer_control_point_index_buffer_offset_indirect_buffer_indirect_buffer_offset(number_of_patch_control_points : UInt64, patch_index_buffer : Buffer | Nil, patch_index_buffer_offset : UInt64, control_point_index_buffer : Buffer, control_point_index_buffer_offset : UInt64, indirect_buffer : Buffer, indirect_buffer_offset : UInt64) : Nil
      retain_encoded(patch_index_buffer)
      retain_encoded(control_point_index_buffer)
      retain_encoded(indirect_buffer)
      self.send("drawIndexedPatches:patchIndexBuffer:patchIndexBufferOffset:controlPointIndexBuffer:controlPointIndexBufferOffset:indirectBuffer:indirectBufferOffset:", Void, number_of_patch_control_points, (patch_index_buffer ? patch_index_buffer.to_unsafe : Pointer(Void).null), patch_index_buffer_offset, control_point_index_buffer.to_unsafe, control_point_index_buffer_offset, indirect_buffer.to_unsafe, indirect_buffer_offset)
    ensure
      Metal.keep_alive({self, number_of_patch_control_points, patch_index_buffer, patch_index_buffer_offset, control_point_index_buffer, control_point_index_buffer_offset, indirect_buffer, indirect_buffer_offset})
    end

    # -[MTLRenderCommandEncoder setTileBytes:length:atIndex:]
    def set_tile_bytes_length_at_index(bytes : Pointer(Void), length : UInt64, index : UInt64) : Nil
      self.send("setTileBytes:length:atIndex:", Void, bytes, length, index)
    ensure
      Metal.keep_alive({self, bytes, length, index})
    end

    # -[MTLRenderCommandEncoder setTileBuffer:offset:atIndex:]
    def set_tile_buffer_offset_at_index(buffer : Buffer | Nil, offset : UInt64, index : UInt64) : Nil
      retain_encoded(buffer)
      self.send("setTileBuffer:offset:atIndex:", Void, (buffer ? buffer.to_unsafe : Pointer(Void).null), offset, index)
    ensure
      Metal.keep_alive({self, buffer, offset, index})
    end

    # -[MTLRenderCommandEncoder setTileBufferOffset:atIndex:]
    def set_tile_buffer_offset_at_index(offset : UInt64, index : UInt64) : Nil
      self.send("setTileBufferOffset:atIndex:", Void, offset, index)
    ensure
      Metal.keep_alive({self, offset, index})
    end

    # -[MTLRenderCommandEncoder setTileBuffers:offsets:withRange:]
    def set_tile_buffers_offsets_with_range(buffers : ObjectPointer(Buffer), offsets : Pointer(UInt64), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(buffers[index]) }
      self.send("setTileBuffers:offsets:withRange:", Void, buffers.to_unsafe, offsets, range)
    ensure
      Metal.keep_alive({self, buffers, offsets, range})
    end

    # -[MTLRenderCommandEncoder setTileTexture:atIndex:]
    def set_tile_texture_at_index(texture : Texture | Nil, index : UInt64) : Nil
      retain_encoded(texture)
      self.send("setTileTexture:atIndex:", Void, (texture ? texture.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, texture, index})
    end

    # -[MTLRenderCommandEncoder setTileTextures:withRange:]
    def set_tile_textures_with_range(textures : ObjectPointer(Texture), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(textures[index]) }
      self.send("setTileTextures:withRange:", Void, textures.to_unsafe, range)
    ensure
      Metal.keep_alive({self, textures, range})
    end

    # -[MTLRenderCommandEncoder setTileSamplerState:atIndex:]
    def set_tile_sampler_state_at_index(sampler : SamplerState | Nil, index : UInt64) : Nil
      retain_encoded(sampler)
      self.send("setTileSamplerState:atIndex:", Void, (sampler ? sampler.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, sampler, index})
    end

    # -[MTLRenderCommandEncoder setTileSamplerStates:withRange:]
    def set_tile_sampler_states_with_range(samplers : ObjectPointer(SamplerState), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(samplers[index]) }
      self.send("setTileSamplerStates:withRange:", Void, samplers.to_unsafe, range)
    ensure
      Metal.keep_alive({self, samplers, range})
    end

    # -[MTLRenderCommandEncoder setTileSamplerState:lodMinClamp:lodMaxClamp:atIndex:]
    def set_tile_sampler_state_lod_min_clamp_lod_max_clamp_at_index(sampler : SamplerState | Nil, lod_min_clamp : Float32, lod_max_clamp : Float32, index : UInt64) : Nil
      retain_encoded(sampler)
      self.send("setTileSamplerState:lodMinClamp:lodMaxClamp:atIndex:", Void, (sampler ? sampler.to_unsafe : Pointer(Void).null), lod_min_clamp, lod_max_clamp, index)
    ensure
      Metal.keep_alive({self, sampler, lod_min_clamp, lod_max_clamp, index})
    end

    # -[MTLRenderCommandEncoder setTileSamplerStates:lodMinClamps:lodMaxClamps:withRange:]
    def set_tile_sampler_states_lod_min_clamps_lod_max_clamps_with_range(samplers : ObjectPointer(SamplerState), lod_min_clamps : Pointer(Float32), lod_max_clamps : Pointer(Float32), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(samplers[index]) }
      self.send("setTileSamplerStates:lodMinClamps:lodMaxClamps:withRange:", Void, samplers.to_unsafe, lod_min_clamps, lod_max_clamps, range)
    ensure
      Metal.keep_alive({self, samplers, lod_min_clamps, lod_max_clamps, range})
    end

    # -[MTLRenderCommandEncoder setTileVisibleFunctionTable:atBufferIndex:]
    def set_tile_visible_function_table_at_buffer_index(function_table : VisibleFunctionTable | Nil, buffer_index : UInt64) : Nil
      retain_encoded(function_table)
      self.send("setTileVisibleFunctionTable:atBufferIndex:", Void, (function_table ? function_table.to_unsafe : Pointer(Void).null), buffer_index)
    ensure
      Metal.keep_alive({self, function_table, buffer_index})
    end

    # -[MTLRenderCommandEncoder setTileVisibleFunctionTables:withBufferRange:]
    def set_tile_visible_function_tables_with_buffer_range(function_tables : ObjectPointer(VisibleFunctionTable), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(function_tables[index]) }
      self.send("setTileVisibleFunctionTables:withBufferRange:", Void, function_tables.to_unsafe, range)
    ensure
      Metal.keep_alive({self, function_tables, range})
    end

    # -[MTLRenderCommandEncoder setTileIntersectionFunctionTable:atBufferIndex:]
    def set_tile_intersection_function_table_at_buffer_index(intersection_function_table : IntersectionFunctionTable | Nil, buffer_index : UInt64) : Nil
      retain_encoded(intersection_function_table)
      self.send("setTileIntersectionFunctionTable:atBufferIndex:", Void, (intersection_function_table ? intersection_function_table.to_unsafe : Pointer(Void).null), buffer_index)
    ensure
      Metal.keep_alive({self, intersection_function_table, buffer_index})
    end

    # -[MTLRenderCommandEncoder setTileIntersectionFunctionTables:withBufferRange:]
    def set_tile_intersection_function_tables_with_buffer_range(intersection_function_tables : ObjectPointer(IntersectionFunctionTable), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(intersection_function_tables[index]) }
      self.send("setTileIntersectionFunctionTables:withBufferRange:", Void, intersection_function_tables.to_unsafe, range)
    ensure
      Metal.keep_alive({self, intersection_function_tables, range})
    end

    # -[MTLRenderCommandEncoder setTileAccelerationStructure:atBufferIndex:]
    def set_tile_acceleration_structure_at_buffer_index(acceleration_structure : AccelerationStructure | Nil, buffer_index : UInt64) : Nil
      retain_encoded(acceleration_structure)
      self.send("setTileAccelerationStructure:atBufferIndex:", Void, (acceleration_structure ? acceleration_structure.to_unsafe : Pointer(Void).null), buffer_index)
    ensure
      Metal.keep_alive({self, acceleration_structure, buffer_index})
    end

    # -[MTLRenderCommandEncoder dispatchThreadsPerTile:]
    def dispatch_threads_per_tile(threads_per_tile : LibMetal::Size) : Nil
      self.send("dispatchThreadsPerTile:", Void, threads_per_tile)
    ensure
      Metal.keep_alive({self, threads_per_tile})
    end

    # -[MTLRenderCommandEncoder setThreadgroupMemoryLength:offset:atIndex:]
    def set_threadgroup_memory_length_offset_at_index(length : UInt64, offset : UInt64, index : UInt64) : Nil
      self.send("setThreadgroupMemoryLength:offset:atIndex:", Void, length, offset, index)
    ensure
      Metal.keep_alive({self, length, offset, index})
    end

    # -[MTLRenderCommandEncoder useResource:usage:]
    def use_resource_usage(resource : Resource, usage : ResourceUsage) : Nil
      retain_encoded(resource)
      self.send("useResource:usage:", Void, resource.to_unsafe, usage.value)
    ensure
      Metal.keep_alive({self, resource, usage})
    end

    # -[MTLRenderCommandEncoder useResources:count:usage:]
    def use_resources_count_usage(resources : ObjectPointer(Resource), count : UInt64, usage : ResourceUsage) : Nil
      count.times { |index| retain_encoded(resources[index]) }
      self.send("useResources:count:usage:", Void, resources.to_unsafe, count, usage.value)
    ensure
      Metal.keep_alive({self, resources, count, usage})
    end

    # -[MTLRenderCommandEncoder useResource:usage:stages:]
    def use_resource_usage_stages(resource : Resource, usage : ResourceUsage, stages : RenderStages) : Nil
      retain_encoded(resource)
      self.send("useResource:usage:stages:", Void, resource.to_unsafe, usage.value, stages.value)
    ensure
      Metal.keep_alive({self, resource, usage, stages})
    end

    # -[MTLRenderCommandEncoder useResources:count:usage:stages:]
    def use_resources_count_usage_stages(resources : ObjectPointer(Resource), count : UInt64, usage : ResourceUsage, stages : RenderStages) : Nil
      count.times { |index| retain_encoded(resources[index]) }
      self.send("useResources:count:usage:stages:", Void, resources.to_unsafe, count, usage.value, stages.value)
    ensure
      Metal.keep_alive({self, resources, count, usage, stages})
    end

    # -[MTLRenderCommandEncoder useHeap:]
    def use_heap(heap : Heap) : Nil
      retain_encoded(heap)
      self.send("useHeap:", Void, heap.to_unsafe)
    ensure
      Metal.keep_alive({self, heap})
    end

    # -[MTLRenderCommandEncoder useHeaps:count:]
    def use_heaps_count(heaps : ObjectPointer(Heap), count : UInt64) : Nil
      count.times { |index| retain_encoded(heaps[index]) }
      self.send("useHeaps:count:", Void, heaps.to_unsafe, count)
    ensure
      Metal.keep_alive({self, heaps, count})
    end

    # -[MTLRenderCommandEncoder useHeap:stages:]
    def use_heap_stages(heap : Heap, stages : RenderStages) : Nil
      retain_encoded(heap)
      self.send("useHeap:stages:", Void, heap.to_unsafe, stages.value)
    ensure
      Metal.keep_alive({self, heap, stages})
    end

    # -[MTLRenderCommandEncoder useHeaps:count:stages:]
    def use_heaps_count_stages(heaps : ObjectPointer(Heap), count : UInt64, stages : RenderStages) : Nil
      count.times { |index| retain_encoded(heaps[index]) }
      self.send("useHeaps:count:stages:", Void, heaps.to_unsafe, count, stages.value)
    ensure
      Metal.keep_alive({self, heaps, count, stages})
    end

    # -[MTLRenderCommandEncoder executeCommandsInBuffer:withRange:]
    def execute_commands_in_buffer_with_range(indirect_command_buffer : IndirectCommandBuffer, execution_range : LibMetal::Range) : Nil
      retain_encoded(indirect_command_buffer)
      self.send("executeCommandsInBuffer:withRange:", Void, indirect_command_buffer.to_unsafe, execution_range)
    ensure
      Metal.keep_alive({self, indirect_command_buffer, execution_range})
    end

    # -[MTLRenderCommandEncoder executeCommandsInBuffer:indirectBuffer:indirectBufferOffset:]
    def execute_commands_in_buffer_indirect_buffer_indirect_buffer_offset(indirect_commandbuffer : IndirectCommandBuffer, indirect_range_buffer : Buffer, indirect_buffer_offset : UInt64) : Nil
      retain_encoded(indirect_commandbuffer)
      retain_encoded(indirect_range_buffer)
      self.send("executeCommandsInBuffer:indirectBuffer:indirectBufferOffset:", Void, indirect_commandbuffer.to_unsafe, indirect_range_buffer.to_unsafe, indirect_buffer_offset)
    ensure
      Metal.keep_alive({self, indirect_commandbuffer, indirect_range_buffer, indirect_buffer_offset})
    end

    # -[MTLRenderCommandEncoder memoryBarrierWithScope:afterStages:beforeStages:]
    def memory_barrier_with_scope_after_stages_before_stages(scope : BarrierScope, after : RenderStages, before : RenderStages) : Nil
      self.send("memoryBarrierWithScope:afterStages:beforeStages:", Void, scope.value, after.value, before.value)
    ensure
      Metal.keep_alive({self, scope, after, before})
    end

    # -[MTLRenderCommandEncoder memoryBarrierWithResources:count:afterStages:beforeStages:]
    def memory_barrier_with_resources_count_after_stages_before_stages(resources : ObjectPointer(Resource), count : UInt64, after : RenderStages, before : RenderStages) : Nil
      count.times { |index| retain_encoded(resources[index]) }
      self.send("memoryBarrierWithResources:count:afterStages:beforeStages:", Void, resources.to_unsafe, count, after.value, before.value)
    ensure
      Metal.keep_alive({self, resources, count, after, before})
    end

    # -[MTLRenderCommandEncoder sampleCountersInBuffer:atSampleIndex:withBarrier:]
    def sample_counters_in_buffer_at_sample_index_with_barrier(sample_buffer : CounterSampleBuffer, sample_index : UInt64, barrier : Bool) : Nil
      retain_encoded(sample_buffer)
      self.send("sampleCountersInBuffer:atSampleIndex:withBarrier:", Void, sample_buffer.to_unsafe, sample_index, barrier)
    ensure
      Metal.keep_alive({self, sample_buffer, sample_index, barrier})
    end

    # -[MTLRenderCommandEncoder setColorAttachmentMap:]
    def set_color_attachment_map(mapping : LogicalToPhysicalColorAttachmentMap | Nil) : Nil
      retain_encoded(mapping)
      self.send("setColorAttachmentMap:", Void, (mapping ? mapping.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, mapping})
    end

    # -[MTLRenderCommandEncoder tileWidth]
    def tile_width : UInt64
      self.send("tileWidth", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderCommandEncoder tileHeight]
    def tile_height : UInt64
      self.send("tileHeight", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class FunctionHandle < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLFunctionHandle functionType]
    def function_type : FunctionType
      FunctionType.new(self.send("functionType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionHandle name]
    def name : String
      Object.read_string(self.send("name", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionHandle device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionHandle gpuResourceID]
    def gpu_resource_id : LibMetal::ResourceID
      self.send("gpuResourceID", LibMetal::ResourceID)
    ensure
      Metal.keep_alive({self})
    end
  end

  class VisibleFunctionTableDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLVisibleFunctionTableDescriptor"), owned: true)
    end

    # +[MTLVisibleFunctionTableDescriptor visibleFunctionTableDescriptor]
    def self.visible_function_table_descriptor : VisibleFunctionTableDescriptor
      VisibleFunctionTableDescriptor.from_native(Object.new(LibMetal.get_class("MTLVisibleFunctionTableDescriptor")).send("visibleFunctionTableDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLVisibleFunctionTableDescriptor functionCount]
    def function_count : UInt64
      self.send("functionCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLVisibleFunctionTableDescriptor setFunctionCount:]
    def function_count=(function_count : UInt64) : Nil
      self.send("setFunctionCount:", Void, function_count)
    ensure
      Metal.keep_alive({self, function_count})
    end
  end

  class VisibleFunctionTable < Resource
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLVisibleFunctionTable setFunction:atIndex:]
    def set_function_at_index(function : FunctionHandle | Nil, index : UInt64) : Nil
      self.send("setFunction:atIndex:", Void, (function ? function.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, function, index})
    end

    # -[MTLVisibleFunctionTable setFunctions:withRange:]
    def set_functions_with_range(functions : ObjectPointer(FunctionHandle), range : LibMetal::Range) : Nil
      self.send("setFunctions:withRange:", Void, functions.to_unsafe, range)
    ensure
      Metal.keep_alive({self, functions, range})
    end

    # -[MTLVisibleFunctionTable gpuResourceID]
    def gpu_resource_id : LibMetal::ResourceID
      self.send("gpuResourceID", LibMetal::ResourceID)
    ensure
      Metal.keep_alive({self})
    end
  end

  class RenderPipelineColorAttachmentDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLRenderPipelineColorAttachmentDescriptor"), owned: true)
    end

    # -[MTLRenderPipelineColorAttachmentDescriptor pixelFormat]
    def pixel_format : PixelFormat
      PixelFormat.new(self.send("pixelFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineColorAttachmentDescriptor setPixelFormat:]
    def pixel_format=(pixel_format : PixelFormat) : Nil
      self.send("setPixelFormat:", Void, pixel_format.value)
    ensure
      Metal.keep_alive({self, pixel_format})
    end

    # -[MTLRenderPipelineColorAttachmentDescriptor isBlendingEnabled]
    def blending_enabled : Bool
      self.send("isBlendingEnabled", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineColorAttachmentDescriptor setBlendingEnabled:]
    def blending_enabled=(blending_enabled : Bool) : Nil
      self.send("setBlendingEnabled:", Void, blending_enabled)
    ensure
      Metal.keep_alive({self, blending_enabled})
    end

    # -[MTLRenderPipelineColorAttachmentDescriptor sourceRGBBlendFactor]
    def source_rgb_blend_factor : BlendFactor
      BlendFactor.new(self.send("sourceRGBBlendFactor", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineColorAttachmentDescriptor setSourceRGBBlendFactor:]
    def source_rgb_blend_factor=(source_rgb_blend_factor : BlendFactor) : Nil
      self.send("setSourceRGBBlendFactor:", Void, source_rgb_blend_factor.value)
    ensure
      Metal.keep_alive({self, source_rgb_blend_factor})
    end

    # -[MTLRenderPipelineColorAttachmentDescriptor destinationRGBBlendFactor]
    def destination_rgb_blend_factor : BlendFactor
      BlendFactor.new(self.send("destinationRGBBlendFactor", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineColorAttachmentDescriptor setDestinationRGBBlendFactor:]
    def destination_rgb_blend_factor=(destination_rgb_blend_factor : BlendFactor) : Nil
      self.send("setDestinationRGBBlendFactor:", Void, destination_rgb_blend_factor.value)
    ensure
      Metal.keep_alive({self, destination_rgb_blend_factor})
    end

    # -[MTLRenderPipelineColorAttachmentDescriptor rgbBlendOperation]
    def rgb_blend_operation : BlendOperation
      BlendOperation.new(self.send("rgbBlendOperation", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineColorAttachmentDescriptor setRgbBlendOperation:]
    def rgb_blend_operation=(rgb_blend_operation : BlendOperation) : Nil
      self.send("setRgbBlendOperation:", Void, rgb_blend_operation.value)
    ensure
      Metal.keep_alive({self, rgb_blend_operation})
    end

    # -[MTLRenderPipelineColorAttachmentDescriptor sourceAlphaBlendFactor]
    def source_alpha_blend_factor : BlendFactor
      BlendFactor.new(self.send("sourceAlphaBlendFactor", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineColorAttachmentDescriptor setSourceAlphaBlendFactor:]
    def source_alpha_blend_factor=(source_alpha_blend_factor : BlendFactor) : Nil
      self.send("setSourceAlphaBlendFactor:", Void, source_alpha_blend_factor.value)
    ensure
      Metal.keep_alive({self, source_alpha_blend_factor})
    end

    # -[MTLRenderPipelineColorAttachmentDescriptor destinationAlphaBlendFactor]
    def destination_alpha_blend_factor : BlendFactor
      BlendFactor.new(self.send("destinationAlphaBlendFactor", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineColorAttachmentDescriptor setDestinationAlphaBlendFactor:]
    def destination_alpha_blend_factor=(destination_alpha_blend_factor : BlendFactor) : Nil
      self.send("setDestinationAlphaBlendFactor:", Void, destination_alpha_blend_factor.value)
    ensure
      Metal.keep_alive({self, destination_alpha_blend_factor})
    end

    # -[MTLRenderPipelineColorAttachmentDescriptor alphaBlendOperation]
    def alpha_blend_operation : BlendOperation
      BlendOperation.new(self.send("alphaBlendOperation", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineColorAttachmentDescriptor setAlphaBlendOperation:]
    def alpha_blend_operation=(alpha_blend_operation : BlendOperation) : Nil
      self.send("setAlphaBlendOperation:", Void, alpha_blend_operation.value)
    ensure
      Metal.keep_alive({self, alpha_blend_operation})
    end

    # -[MTLRenderPipelineColorAttachmentDescriptor writeMask]
    def write_mask : ColorWriteMask
      ColorWriteMask.new(self.send("writeMask", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineColorAttachmentDescriptor setWriteMask:]
    def write_mask=(write_mask : ColorWriteMask) : Nil
      self.send("setWriteMask:", Void, write_mask.value)
    ensure
      Metal.keep_alive({self, write_mask})
    end
  end

  class LogicalToPhysicalColorAttachmentMap < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLLogicalToPhysicalColorAttachmentMap"), owned: true)
    end

    # -[MTLLogicalToPhysicalColorAttachmentMap setPhysicalIndex:forLogicalIndex:]
    def set_physical_index_for_logical_index(physical_index : UInt64, logical_index : UInt64) : Nil
      self.send("setPhysicalIndex:forLogicalIndex:", Void, physical_index, logical_index)
    ensure
      Metal.keep_alive({self, physical_index, logical_index})
    end

    # -[MTLLogicalToPhysicalColorAttachmentMap getPhysicalIndexForLogicalIndex:]
    def get_physical_index_for_logical_index(logical_index : UInt64) : UInt64
      self.send("getPhysicalIndexForLogicalIndex:", UInt64, logical_index)
    ensure
      Metal.keep_alive({self, logical_index})
    end

    # -[MTLLogicalToPhysicalColorAttachmentMap reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end
  end

  class RenderPipelineReflection < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLRenderPipelineReflection"), owned: true)
    end

    # -[MTLRenderPipelineReflection vertexBindings]
    def vertex_bindings : NativeArray(Binding)
      NativeArray(Binding).from_native(self.send("vertexBindings", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineReflection fragmentBindings]
    def fragment_bindings : NativeArray(Binding)
      NativeArray(Binding).from_native(self.send("fragmentBindings", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineReflection tileBindings]
    def tile_bindings : NativeArray(Binding)
      NativeArray(Binding).from_native(self.send("tileBindings", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineReflection objectBindings]
    def object_bindings : NativeArray(Binding)
      NativeArray(Binding).from_native(self.send("objectBindings", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineReflection meshBindings]
    def mesh_bindings : NativeArray(Binding)
      NativeArray(Binding).from_native(self.send("meshBindings", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineReflection vertexArguments]
    def vertex_arguments : NativeArray(Argument) | Nil
      NativeArray(Argument).from_native(self.send("vertexArguments", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineReflection fragmentArguments]
    def fragment_arguments : NativeArray(Argument) | Nil
      NativeArray(Argument).from_native(self.send("fragmentArguments", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineReflection tileArguments]
    def tile_arguments : NativeArray(Argument) | Nil
      NativeArray(Argument).from_native(self.send("tileArguments", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end
  end

  class RenderPipelineDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLRenderPipelineDescriptor"), owned: true)
    end

    # -[MTLRenderPipelineDescriptor reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLRenderPipelineDescriptor vertexFunction]
    def vertex_function : Function | Nil
      Function.from_native(self.send("vertexFunction", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setVertexFunction:]
    def vertex_function=(vertex_function : Function | Nil) : Nil
      self.send("setVertexFunction:", Void, (vertex_function ? vertex_function.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, vertex_function})
    end

    # -[MTLRenderPipelineDescriptor fragmentFunction]
    def fragment_function : Function | Nil
      Function.from_native(self.send("fragmentFunction", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setFragmentFunction:]
    def fragment_function=(fragment_function : Function | Nil) : Nil
      self.send("setFragmentFunction:", Void, (fragment_function ? fragment_function.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, fragment_function})
    end

    # -[MTLRenderPipelineDescriptor vertexDescriptor]
    def vertex_descriptor : VertexDescriptor | Nil
      VertexDescriptor.from_native(self.send("vertexDescriptor", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setVertexDescriptor:]
    def vertex_descriptor=(vertex_descriptor : VertexDescriptor | Nil) : Nil
      self.send("setVertexDescriptor:", Void, (vertex_descriptor ? vertex_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, vertex_descriptor})
    end

    # -[MTLRenderPipelineDescriptor sampleCount]
    def sample_count : UInt64
      self.send("sampleCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setSampleCount:]
    def sample_count=(sample_count : UInt64) : Nil
      self.send("setSampleCount:", Void, sample_count)
    ensure
      Metal.keep_alive({self, sample_count})
    end

    # -[MTLRenderPipelineDescriptor rasterSampleCount]
    def raster_sample_count : UInt64
      self.send("rasterSampleCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setRasterSampleCount:]
    def raster_sample_count=(raster_sample_count : UInt64) : Nil
      self.send("setRasterSampleCount:", Void, raster_sample_count)
    ensure
      Metal.keep_alive({self, raster_sample_count})
    end

    # -[MTLRenderPipelineDescriptor isAlphaToCoverageEnabled]
    def alpha_to_coverage_enabled : Bool
      self.send("isAlphaToCoverageEnabled", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setAlphaToCoverageEnabled:]
    def alpha_to_coverage_enabled=(alpha_to_coverage_enabled : Bool) : Nil
      self.send("setAlphaToCoverageEnabled:", Void, alpha_to_coverage_enabled)
    ensure
      Metal.keep_alive({self, alpha_to_coverage_enabled})
    end

    # -[MTLRenderPipelineDescriptor isAlphaToOneEnabled]
    def alpha_to_one_enabled : Bool
      self.send("isAlphaToOneEnabled", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setAlphaToOneEnabled:]
    def alpha_to_one_enabled=(alpha_to_one_enabled : Bool) : Nil
      self.send("setAlphaToOneEnabled:", Void, alpha_to_one_enabled)
    ensure
      Metal.keep_alive({self, alpha_to_one_enabled})
    end

    # -[MTLRenderPipelineDescriptor isRasterizationEnabled]
    def rasterization_enabled : Bool
      self.send("isRasterizationEnabled", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setRasterizationEnabled:]
    def rasterization_enabled=(rasterization_enabled : Bool) : Nil
      self.send("setRasterizationEnabled:", Void, rasterization_enabled)
    ensure
      Metal.keep_alive({self, rasterization_enabled})
    end

    # -[MTLRenderPipelineDescriptor maxVertexAmplificationCount]
    def max_vertex_amplification_count : UInt64
      self.send("maxVertexAmplificationCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setMaxVertexAmplificationCount:]
    def max_vertex_amplification_count=(max_vertex_amplification_count : UInt64) : Nil
      self.send("setMaxVertexAmplificationCount:", Void, max_vertex_amplification_count)
    ensure
      Metal.keep_alive({self, max_vertex_amplification_count})
    end

    # -[MTLRenderPipelineDescriptor colorAttachments]
    def color_attachments : RenderPipelineColorAttachmentDescriptorArray
      RenderPipelineColorAttachmentDescriptorArray.from_native(self.send("colorAttachments", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor depthAttachmentPixelFormat]
    def depth_attachment_pixel_format : PixelFormat
      PixelFormat.new(self.send("depthAttachmentPixelFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setDepthAttachmentPixelFormat:]
    def depth_attachment_pixel_format=(depth_attachment_pixel_format : PixelFormat) : Nil
      self.send("setDepthAttachmentPixelFormat:", Void, depth_attachment_pixel_format.value)
    ensure
      Metal.keep_alive({self, depth_attachment_pixel_format})
    end

    # -[MTLRenderPipelineDescriptor stencilAttachmentPixelFormat]
    def stencil_attachment_pixel_format : PixelFormat
      PixelFormat.new(self.send("stencilAttachmentPixelFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setStencilAttachmentPixelFormat:]
    def stencil_attachment_pixel_format=(stencil_attachment_pixel_format : PixelFormat) : Nil
      self.send("setStencilAttachmentPixelFormat:", Void, stencil_attachment_pixel_format.value)
    ensure
      Metal.keep_alive({self, stencil_attachment_pixel_format})
    end

    # -[MTLRenderPipelineDescriptor inputPrimitiveTopology]
    def input_primitive_topology : PrimitiveTopologyClass
      PrimitiveTopologyClass.new(self.send("inputPrimitiveTopology", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setInputPrimitiveTopology:]
    def input_primitive_topology=(input_primitive_topology : PrimitiveTopologyClass) : Nil
      self.send("setInputPrimitiveTopology:", Void, input_primitive_topology.value)
    ensure
      Metal.keep_alive({self, input_primitive_topology})
    end

    # -[MTLRenderPipelineDescriptor tessellationPartitionMode]
    def tessellation_partition_mode : TessellationPartitionMode
      TessellationPartitionMode.new(self.send("tessellationPartitionMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setTessellationPartitionMode:]
    def tessellation_partition_mode=(tessellation_partition_mode : TessellationPartitionMode) : Nil
      self.send("setTessellationPartitionMode:", Void, tessellation_partition_mode.value)
    ensure
      Metal.keep_alive({self, tessellation_partition_mode})
    end

    # -[MTLRenderPipelineDescriptor maxTessellationFactor]
    def max_tessellation_factor : UInt64
      self.send("maxTessellationFactor", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setMaxTessellationFactor:]
    def max_tessellation_factor=(max_tessellation_factor : UInt64) : Nil
      self.send("setMaxTessellationFactor:", Void, max_tessellation_factor)
    ensure
      Metal.keep_alive({self, max_tessellation_factor})
    end

    # -[MTLRenderPipelineDescriptor isTessellationFactorScaleEnabled]
    def tessellation_factor_scale_enabled : Bool
      self.send("isTessellationFactorScaleEnabled", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setTessellationFactorScaleEnabled:]
    def tessellation_factor_scale_enabled=(tessellation_factor_scale_enabled : Bool) : Nil
      self.send("setTessellationFactorScaleEnabled:", Void, tessellation_factor_scale_enabled)
    ensure
      Metal.keep_alive({self, tessellation_factor_scale_enabled})
    end

    # -[MTLRenderPipelineDescriptor tessellationFactorFormat]
    def tessellation_factor_format : TessellationFactorFormat
      TessellationFactorFormat.new(self.send("tessellationFactorFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setTessellationFactorFormat:]
    def tessellation_factor_format=(tessellation_factor_format : TessellationFactorFormat) : Nil
      self.send("setTessellationFactorFormat:", Void, tessellation_factor_format.value)
    ensure
      Metal.keep_alive({self, tessellation_factor_format})
    end

    # -[MTLRenderPipelineDescriptor tessellationControlPointIndexType]
    def tessellation_control_point_index_type : TessellationControlPointIndexType
      TessellationControlPointIndexType.new(self.send("tessellationControlPointIndexType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setTessellationControlPointIndexType:]
    def tessellation_control_point_index_type=(tessellation_control_point_index_type : TessellationControlPointIndexType) : Nil
      self.send("setTessellationControlPointIndexType:", Void, tessellation_control_point_index_type.value)
    ensure
      Metal.keep_alive({self, tessellation_control_point_index_type})
    end

    # -[MTLRenderPipelineDescriptor tessellationFactorStepFunction]
    def tessellation_factor_step_function : TessellationFactorStepFunction
      TessellationFactorStepFunction.new(self.send("tessellationFactorStepFunction", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setTessellationFactorStepFunction:]
    def tessellation_factor_step_function=(tessellation_factor_step_function : TessellationFactorStepFunction) : Nil
      self.send("setTessellationFactorStepFunction:", Void, tessellation_factor_step_function.value)
    ensure
      Metal.keep_alive({self, tessellation_factor_step_function})
    end

    # -[MTLRenderPipelineDescriptor tessellationOutputWindingOrder]
    def tessellation_output_winding_order : Winding
      Winding.new(self.send("tessellationOutputWindingOrder", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setTessellationOutputWindingOrder:]
    def tessellation_output_winding_order=(tessellation_output_winding_order : Winding) : Nil
      self.send("setTessellationOutputWindingOrder:", Void, tessellation_output_winding_order.value)
    ensure
      Metal.keep_alive({self, tessellation_output_winding_order})
    end

    # -[MTLRenderPipelineDescriptor vertexBuffers]
    def vertex_buffers : PipelineBufferDescriptorArray
      PipelineBufferDescriptorArray.from_native(self.send("vertexBuffers", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor fragmentBuffers]
    def fragment_buffers : PipelineBufferDescriptorArray
      PipelineBufferDescriptorArray.from_native(self.send("fragmentBuffers", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor supportIndirectCommandBuffers]
    def support_indirect_command_buffers : Bool
      self.send("supportIndirectCommandBuffers", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setSupportIndirectCommandBuffers:]
    def support_indirect_command_buffers=(support_indirect_command_buffers : Bool) : Nil
      self.send("setSupportIndirectCommandBuffers:", Void, support_indirect_command_buffers)
    ensure
      Metal.keep_alive({self, support_indirect_command_buffers})
    end

    # -[MTLRenderPipelineDescriptor binaryArchives]
    def binary_archives : NativeArray(BinaryArchive) | Nil
      NativeArray(BinaryArchive).from_native(self.send("binaryArchives", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setBinaryArchives:]
    def binary_archives=(binary_archives : NativeArray(BinaryArchive) | Nil) : Nil
      self.send("setBinaryArchives:", Void, (binary_archives ? binary_archives.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, binary_archives})
    end

    # -[MTLRenderPipelineDescriptor vertexPreloadedLibraries]
    def vertex_preloaded_libraries : NativeArray(DynamicLibrary)
      NativeArray(DynamicLibrary).from_native(self.send("vertexPreloadedLibraries", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setVertexPreloadedLibraries:]
    def vertex_preloaded_libraries=(vertex_preloaded_libraries : NativeArray(DynamicLibrary)) : Nil
      self.send("setVertexPreloadedLibraries:", Void, vertex_preloaded_libraries.to_unsafe)
    ensure
      Metal.keep_alive({self, vertex_preloaded_libraries})
    end

    # -[MTLRenderPipelineDescriptor fragmentPreloadedLibraries]
    def fragment_preloaded_libraries : NativeArray(DynamicLibrary)
      NativeArray(DynamicLibrary).from_native(self.send("fragmentPreloadedLibraries", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setFragmentPreloadedLibraries:]
    def fragment_preloaded_libraries=(fragment_preloaded_libraries : NativeArray(DynamicLibrary)) : Nil
      self.send("setFragmentPreloadedLibraries:", Void, fragment_preloaded_libraries.to_unsafe)
    ensure
      Metal.keep_alive({self, fragment_preloaded_libraries})
    end

    # -[MTLRenderPipelineDescriptor vertexLinkedFunctions]
    def vertex_linked_functions : LinkedFunctions
      LinkedFunctions.from_native(self.send("vertexLinkedFunctions", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setVertexLinkedFunctions:]
    def vertex_linked_functions=(vertex_linked_functions : LinkedFunctions | Nil) : Nil
      self.send("setVertexLinkedFunctions:", Void, (vertex_linked_functions ? vertex_linked_functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, vertex_linked_functions})
    end

    # -[MTLRenderPipelineDescriptor fragmentLinkedFunctions]
    def fragment_linked_functions : LinkedFunctions
      LinkedFunctions.from_native(self.send("fragmentLinkedFunctions", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setFragmentLinkedFunctions:]
    def fragment_linked_functions=(fragment_linked_functions : LinkedFunctions | Nil) : Nil
      self.send("setFragmentLinkedFunctions:", Void, (fragment_linked_functions ? fragment_linked_functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, fragment_linked_functions})
    end

    # -[MTLRenderPipelineDescriptor supportAddingVertexBinaryFunctions]
    def support_adding_vertex_binary_functions : Bool
      self.send("supportAddingVertexBinaryFunctions", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setSupportAddingVertexBinaryFunctions:]
    def support_adding_vertex_binary_functions=(support_adding_vertex_binary_functions : Bool) : Nil
      self.send("setSupportAddingVertexBinaryFunctions:", Void, support_adding_vertex_binary_functions)
    ensure
      Metal.keep_alive({self, support_adding_vertex_binary_functions})
    end

    # -[MTLRenderPipelineDescriptor supportAddingFragmentBinaryFunctions]
    def support_adding_fragment_binary_functions : Bool
      self.send("supportAddingFragmentBinaryFunctions", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setSupportAddingFragmentBinaryFunctions:]
    def support_adding_fragment_binary_functions=(support_adding_fragment_binary_functions : Bool) : Nil
      self.send("setSupportAddingFragmentBinaryFunctions:", Void, support_adding_fragment_binary_functions)
    ensure
      Metal.keep_alive({self, support_adding_fragment_binary_functions})
    end

    # -[MTLRenderPipelineDescriptor maxVertexCallStackDepth]
    def max_vertex_call_stack_depth : UInt64
      self.send("maxVertexCallStackDepth", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setMaxVertexCallStackDepth:]
    def max_vertex_call_stack_depth=(max_vertex_call_stack_depth : UInt64) : Nil
      self.send("setMaxVertexCallStackDepth:", Void, max_vertex_call_stack_depth)
    ensure
      Metal.keep_alive({self, max_vertex_call_stack_depth})
    end

    # -[MTLRenderPipelineDescriptor maxFragmentCallStackDepth]
    def max_fragment_call_stack_depth : UInt64
      self.send("maxFragmentCallStackDepth", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setMaxFragmentCallStackDepth:]
    def max_fragment_call_stack_depth=(max_fragment_call_stack_depth : UInt64) : Nil
      self.send("setMaxFragmentCallStackDepth:", Void, max_fragment_call_stack_depth)
    ensure
      Metal.keep_alive({self, max_fragment_call_stack_depth})
    end

    # -[MTLRenderPipelineDescriptor shaderValidation]
    def shader_validation : ShaderValidation
      ShaderValidation.new(self.send("shaderValidation", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineDescriptor setShaderValidation:]
    def shader_validation=(shader_validation : ShaderValidation) : Nil
      self.send("setShaderValidation:", Void, shader_validation.value)
    ensure
      Metal.keep_alive({self, shader_validation})
    end
  end

  class RenderPipelineFunctionsDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLRenderPipelineFunctionsDescriptor"), owned: true)
    end

    # -[MTLRenderPipelineFunctionsDescriptor vertexAdditionalBinaryFunctions]
    def vertex_additional_binary_functions : NativeArray(Function) | Nil
      NativeArray(Function).from_native(self.send("vertexAdditionalBinaryFunctions", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineFunctionsDescriptor setVertexAdditionalBinaryFunctions:]
    def vertex_additional_binary_functions=(vertex_additional_binary_functions : NativeArray(Function) | Nil) : Nil
      self.send("setVertexAdditionalBinaryFunctions:", Void, (vertex_additional_binary_functions ? vertex_additional_binary_functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, vertex_additional_binary_functions})
    end

    # -[MTLRenderPipelineFunctionsDescriptor fragmentAdditionalBinaryFunctions]
    def fragment_additional_binary_functions : NativeArray(Function) | Nil
      NativeArray(Function).from_native(self.send("fragmentAdditionalBinaryFunctions", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineFunctionsDescriptor setFragmentAdditionalBinaryFunctions:]
    def fragment_additional_binary_functions=(fragment_additional_binary_functions : NativeArray(Function) | Nil) : Nil
      self.send("setFragmentAdditionalBinaryFunctions:", Void, (fragment_additional_binary_functions ? fragment_additional_binary_functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, fragment_additional_binary_functions})
    end

    # -[MTLRenderPipelineFunctionsDescriptor tileAdditionalBinaryFunctions]
    def tile_additional_binary_functions : NativeArray(Function) | Nil
      NativeArray(Function).from_native(self.send("tileAdditionalBinaryFunctions", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineFunctionsDescriptor setTileAdditionalBinaryFunctions:]
    def tile_additional_binary_functions=(tile_additional_binary_functions : NativeArray(Function) | Nil) : Nil
      self.send("setTileAdditionalBinaryFunctions:", Void, (tile_additional_binary_functions ? tile_additional_binary_functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, tile_additional_binary_functions})
    end
  end

  class RenderPipelineState < Allocation
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLRenderPipelineState functionHandleWithName:stage:]
    def function_handle_with_name_stage(name : String, stage : RenderStages) : FunctionHandle | Nil
      FunctionHandle.from_native(self.send("functionHandleWithName:stage:", Pointer(Void), Object.string_handle(name), stage.value), owned: false)
    ensure
      Metal.keep_alive({self, name, stage})
    end

    # -[MTLRenderPipelineState functionHandleWithBinaryFunction:stage:]
    def function_handle_with_binary_function_stage(function : Metal4BinaryFunction, stage : RenderStages) : FunctionHandle | Nil
      FunctionHandle.from_native(self.send("functionHandleWithBinaryFunction:stage:", Pointer(Void), function.to_unsafe, stage.value), owned: false)
    ensure
      Metal.keep_alive({self, function, stage})
    end

    # -[MTLRenderPipelineState newRenderPipelineStateWithBinaryFunctions:error:]
    def new_render_pipeline_state_with_binary_functions_error(binary_functions_descriptor : Metal4RenderPipelineBinaryFunctionsDescriptor, error : ObjectPointer(NativeError)) : RenderPipelineState | Nil
      RenderPipelineState.from_native(self.send("newRenderPipelineStateWithBinaryFunctions:error:", Pointer(Void), binary_functions_descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, binary_functions_descriptor, error})
    end

    # -[MTLRenderPipelineState newRenderPipelineDescriptorForSpecialization]
    def new_render_pipeline_descriptor_for_specialization : Metal4PipelineDescriptor
      Metal4PipelineDescriptor.from_native(self.send("newRenderPipelineDescriptorForSpecialization", Pointer(Void)), owned: true).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineState imageblockMemoryLengthForDimensions:]
    def imageblock_memory_length_for_dimensions(imageblock_dimensions : LibMetal::Size) : UInt64
      self.send("imageblockMemoryLengthForDimensions:", UInt64, imageblock_dimensions)
    ensure
      Metal.keep_alive({self, imageblock_dimensions})
    end

    # -[MTLRenderPipelineState functionHandleWithFunction:stage:]
    def function_handle_with_function_stage(function : Function, stage : RenderStages) : FunctionHandle | Nil
      FunctionHandle.from_native(self.send("functionHandleWithFunction:stage:", Pointer(Void), function.to_unsafe, stage.value), owned: false)
    ensure
      Metal.keep_alive({self, function, stage})
    end

    # -[MTLRenderPipelineState newVisibleFunctionTableWithDescriptor:stage:]
    def new_visible_function_table_with_descriptor_stage(descriptor : VisibleFunctionTableDescriptor, stage : RenderStages) : VisibleFunctionTable | Nil
      VisibleFunctionTable.from_native(self.send("newVisibleFunctionTableWithDescriptor:stage:", Pointer(Void), descriptor.to_unsafe, stage.value), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, stage})
    end

    # -[MTLRenderPipelineState newIntersectionFunctionTableWithDescriptor:stage:]
    def new_intersection_function_table_with_descriptor_stage(descriptor : IntersectionFunctionTableDescriptor, stage : RenderStages) : IntersectionFunctionTable | Nil
      IntersectionFunctionTable.from_native(self.send("newIntersectionFunctionTableWithDescriptor:stage:", Pointer(Void), descriptor.to_unsafe, stage.value), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, stage})
    end

    # -[MTLRenderPipelineState newRenderPipelineStateWithAdditionalBinaryFunctions:error:]
    def new_render_pipeline_state_with_additional_binary_functions_error(additional_binary_functions : RenderPipelineFunctionsDescriptor, error : ObjectPointer(NativeError)) : RenderPipelineState | Nil
      RenderPipelineState.from_native(self.send("newRenderPipelineStateWithAdditionalBinaryFunctions:error:", Pointer(Void), additional_binary_functions.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, additional_binary_functions, error})
    end

    # -[MTLRenderPipelineState label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineState device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineState reflection]
    def reflection : RenderPipelineReflection | Nil
      RenderPipelineReflection.from_native(self.send("reflection", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineState maxTotalThreadsPerThreadgroup]
    def max_total_threads_per_threadgroup : UInt64
      self.send("maxTotalThreadsPerThreadgroup", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineState threadgroupSizeMatchesTileSize]
    def threadgroup_size_matches_tile_size : Bool
      self.send("threadgroupSizeMatchesTileSize", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineState imageblockSampleLength]
    def imageblock_sample_length : UInt64
      self.send("imageblockSampleLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineState supportIndirectCommandBuffers]
    def support_indirect_command_buffers : Bool
      self.send("supportIndirectCommandBuffers", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineState maxTotalThreadsPerObjectThreadgroup]
    def max_total_threads_per_object_threadgroup : UInt64
      self.send("maxTotalThreadsPerObjectThreadgroup", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineState maxTotalThreadsPerMeshThreadgroup]
    def max_total_threads_per_mesh_threadgroup : UInt64
      self.send("maxTotalThreadsPerMeshThreadgroup", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineState objectThreadExecutionWidth]
    def object_thread_execution_width : UInt64
      self.send("objectThreadExecutionWidth", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineState meshThreadExecutionWidth]
    def mesh_thread_execution_width : UInt64
      self.send("meshThreadExecutionWidth", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineState maxTotalThreadgroupsPerMeshGrid]
    def max_total_threadgroups_per_mesh_grid : UInt64
      self.send("maxTotalThreadgroupsPerMeshGrid", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineState gpuResourceID]
    def gpu_resource_id : LibMetal::ResourceID
      self.send("gpuResourceID", LibMetal::ResourceID)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineState shaderValidation]
    def shader_validation : ShaderValidation
      ShaderValidation.new(self.send("shaderValidation", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineState requiredThreadsPerTileThreadgroup]
    def required_threads_per_tile_threadgroup : LibMetal::Size
      self.send("requiredThreadsPerTileThreadgroup", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineState requiredThreadsPerObjectThreadgroup]
    def required_threads_per_object_threadgroup : LibMetal::Size
      self.send("requiredThreadsPerObjectThreadgroup", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRenderPipelineState requiredThreadsPerMeshThreadgroup]
    def required_threads_per_mesh_threadgroup : LibMetal::Size
      self.send("requiredThreadsPerMeshThreadgroup", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end
  end

  class RenderPipelineColorAttachmentDescriptorArray < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLRenderPipelineColorAttachmentDescriptorArray"), owned: true)
    end

    # -[MTLRenderPipelineColorAttachmentDescriptorArray objectAtIndexedSubscript:]
    def object_at_indexed_subscript(attachment_index : UInt64) : RenderPipelineColorAttachmentDescriptor
      RenderPipelineColorAttachmentDescriptor.from_native(self.send("objectAtIndexedSubscript:", Pointer(Void), attachment_index), owned: false).not_nil!
    ensure
      Metal.keep_alive({self, attachment_index})
    end

    # -[MTLRenderPipelineColorAttachmentDescriptorArray setObject:atIndexedSubscript:]
    def set_object_at_indexed_subscript(attachment : RenderPipelineColorAttachmentDescriptor | Nil, attachment_index : UInt64) : Nil
      self.send("setObject:atIndexedSubscript:", Void, (attachment ? attachment.to_unsafe : Pointer(Void).null), attachment_index)
    ensure
      Metal.keep_alive({self, attachment, attachment_index})
    end
  end

  class TileRenderPipelineColorAttachmentDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLTileRenderPipelineColorAttachmentDescriptor"), owned: true)
    end

    # -[MTLTileRenderPipelineColorAttachmentDescriptor pixelFormat]
    def pixel_format : PixelFormat
      PixelFormat.new(self.send("pixelFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTileRenderPipelineColorAttachmentDescriptor setPixelFormat:]
    def pixel_format=(pixel_format : PixelFormat) : Nil
      self.send("setPixelFormat:", Void, pixel_format.value)
    ensure
      Metal.keep_alive({self, pixel_format})
    end
  end

  class TileRenderPipelineColorAttachmentDescriptorArray < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLTileRenderPipelineColorAttachmentDescriptorArray"), owned: true)
    end

    # -[MTLTileRenderPipelineColorAttachmentDescriptorArray objectAtIndexedSubscript:]
    def object_at_indexed_subscript(attachment_index : UInt64) : TileRenderPipelineColorAttachmentDescriptor
      TileRenderPipelineColorAttachmentDescriptor.from_native(self.send("objectAtIndexedSubscript:", Pointer(Void), attachment_index), owned: false).not_nil!
    ensure
      Metal.keep_alive({self, attachment_index})
    end

    # -[MTLTileRenderPipelineColorAttachmentDescriptorArray setObject:atIndexedSubscript:]
    def set_object_at_indexed_subscript(attachment : TileRenderPipelineColorAttachmentDescriptor, attachment_index : UInt64) : Nil
      self.send("setObject:atIndexedSubscript:", Void, attachment.to_unsafe, attachment_index)
    ensure
      Metal.keep_alive({self, attachment, attachment_index})
    end
  end

  class TileRenderPipelineDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLTileRenderPipelineDescriptor"), owned: true)
    end

    # -[MTLTileRenderPipelineDescriptor reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTileRenderPipelineDescriptor label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTileRenderPipelineDescriptor setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLTileRenderPipelineDescriptor tileFunction]
    def tile_function : Function
      Function.from_native(self.send("tileFunction", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTileRenderPipelineDescriptor setTileFunction:]
    def tile_function=(tile_function : Function) : Nil
      self.send("setTileFunction:", Void, tile_function.to_unsafe)
    ensure
      Metal.keep_alive({self, tile_function})
    end

    # -[MTLTileRenderPipelineDescriptor rasterSampleCount]
    def raster_sample_count : UInt64
      self.send("rasterSampleCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTileRenderPipelineDescriptor setRasterSampleCount:]
    def raster_sample_count=(raster_sample_count : UInt64) : Nil
      self.send("setRasterSampleCount:", Void, raster_sample_count)
    ensure
      Metal.keep_alive({self, raster_sample_count})
    end

    # -[MTLTileRenderPipelineDescriptor colorAttachments]
    def color_attachments : TileRenderPipelineColorAttachmentDescriptorArray
      TileRenderPipelineColorAttachmentDescriptorArray.from_native(self.send("colorAttachments", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTileRenderPipelineDescriptor threadgroupSizeMatchesTileSize]
    def threadgroup_size_matches_tile_size : Bool
      self.send("threadgroupSizeMatchesTileSize", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTileRenderPipelineDescriptor setThreadgroupSizeMatchesTileSize:]
    def threadgroup_size_matches_tile_size=(threadgroup_size_matches_tile_size : Bool) : Nil
      self.send("setThreadgroupSizeMatchesTileSize:", Void, threadgroup_size_matches_tile_size)
    ensure
      Metal.keep_alive({self, threadgroup_size_matches_tile_size})
    end

    # -[MTLTileRenderPipelineDescriptor tileBuffers]
    def tile_buffers : PipelineBufferDescriptorArray
      PipelineBufferDescriptorArray.from_native(self.send("tileBuffers", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTileRenderPipelineDescriptor maxTotalThreadsPerThreadgroup]
    def max_total_threads_per_threadgroup : UInt64
      self.send("maxTotalThreadsPerThreadgroup", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTileRenderPipelineDescriptor setMaxTotalThreadsPerThreadgroup:]
    def max_total_threads_per_threadgroup=(max_total_threads_per_threadgroup : UInt64) : Nil
      self.send("setMaxTotalThreadsPerThreadgroup:", Void, max_total_threads_per_threadgroup)
    ensure
      Metal.keep_alive({self, max_total_threads_per_threadgroup})
    end

    # -[MTLTileRenderPipelineDescriptor binaryArchives]
    def binary_archives : NativeArray(BinaryArchive) | Nil
      NativeArray(BinaryArchive).from_native(self.send("binaryArchives", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTileRenderPipelineDescriptor setBinaryArchives:]
    def binary_archives=(binary_archives : NativeArray(BinaryArchive) | Nil) : Nil
      self.send("setBinaryArchives:", Void, (binary_archives ? binary_archives.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, binary_archives})
    end

    # -[MTLTileRenderPipelineDescriptor preloadedLibraries]
    def preloaded_libraries : NativeArray(DynamicLibrary)
      NativeArray(DynamicLibrary).from_native(self.send("preloadedLibraries", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTileRenderPipelineDescriptor setPreloadedLibraries:]
    def preloaded_libraries=(preloaded_libraries : NativeArray(DynamicLibrary)) : Nil
      self.send("setPreloadedLibraries:", Void, preloaded_libraries.to_unsafe)
    ensure
      Metal.keep_alive({self, preloaded_libraries})
    end

    # -[MTLTileRenderPipelineDescriptor linkedFunctions]
    def linked_functions : LinkedFunctions
      LinkedFunctions.from_native(self.send("linkedFunctions", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTileRenderPipelineDescriptor setLinkedFunctions:]
    def linked_functions=(linked_functions : LinkedFunctions | Nil) : Nil
      self.send("setLinkedFunctions:", Void, (linked_functions ? linked_functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, linked_functions})
    end

    # -[MTLTileRenderPipelineDescriptor supportAddingBinaryFunctions]
    def support_adding_binary_functions : Bool
      self.send("supportAddingBinaryFunctions", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTileRenderPipelineDescriptor setSupportAddingBinaryFunctions:]
    def support_adding_binary_functions=(support_adding_binary_functions : Bool) : Nil
      self.send("setSupportAddingBinaryFunctions:", Void, support_adding_binary_functions)
    ensure
      Metal.keep_alive({self, support_adding_binary_functions})
    end

    # -[MTLTileRenderPipelineDescriptor maxCallStackDepth]
    def max_call_stack_depth : UInt64
      self.send("maxCallStackDepth", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTileRenderPipelineDescriptor setMaxCallStackDepth:]
    def max_call_stack_depth=(max_call_stack_depth : UInt64) : Nil
      self.send("setMaxCallStackDepth:", Void, max_call_stack_depth)
    ensure
      Metal.keep_alive({self, max_call_stack_depth})
    end

    # -[MTLTileRenderPipelineDescriptor shaderValidation]
    def shader_validation : ShaderValidation
      ShaderValidation.new(self.send("shaderValidation", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTileRenderPipelineDescriptor setShaderValidation:]
    def shader_validation=(shader_validation : ShaderValidation) : Nil
      self.send("setShaderValidation:", Void, shader_validation.value)
    ensure
      Metal.keep_alive({self, shader_validation})
    end

    # -[MTLTileRenderPipelineDescriptor requiredThreadsPerThreadgroup]
    def required_threads_per_threadgroup : LibMetal::Size
      self.send("requiredThreadsPerThreadgroup", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLTileRenderPipelineDescriptor setRequiredThreadsPerThreadgroup:]
    def required_threads_per_threadgroup=(required_threads_per_threadgroup : LibMetal::Size) : Nil
      self.send("setRequiredThreadsPerThreadgroup:", Void, required_threads_per_threadgroup)
    ensure
      Metal.keep_alive({self, required_threads_per_threadgroup})
    end
  end

  class MeshRenderPipelineDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLMeshRenderPipelineDescriptor"), owned: true)
    end

    # -[MTLMeshRenderPipelineDescriptor reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLMeshRenderPipelineDescriptor objectFunction]
    def object_function : Function | Nil
      Function.from_native(self.send("objectFunction", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setObjectFunction:]
    def object_function=(object_function : Function | Nil) : Nil
      self.send("setObjectFunction:", Void, (object_function ? object_function.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, object_function})
    end

    # -[MTLMeshRenderPipelineDescriptor meshFunction]
    def mesh_function : Function | Nil
      Function.from_native(self.send("meshFunction", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setMeshFunction:]
    def mesh_function=(mesh_function : Function | Nil) : Nil
      self.send("setMeshFunction:", Void, (mesh_function ? mesh_function.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, mesh_function})
    end

    # -[MTLMeshRenderPipelineDescriptor fragmentFunction]
    def fragment_function : Function | Nil
      Function.from_native(self.send("fragmentFunction", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setFragmentFunction:]
    def fragment_function=(fragment_function : Function | Nil) : Nil
      self.send("setFragmentFunction:", Void, (fragment_function ? fragment_function.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, fragment_function})
    end

    # -[MTLMeshRenderPipelineDescriptor maxTotalThreadsPerObjectThreadgroup]
    def max_total_threads_per_object_threadgroup : UInt64
      self.send("maxTotalThreadsPerObjectThreadgroup", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setMaxTotalThreadsPerObjectThreadgroup:]
    def max_total_threads_per_object_threadgroup=(max_total_threads_per_object_threadgroup : UInt64) : Nil
      self.send("setMaxTotalThreadsPerObjectThreadgroup:", Void, max_total_threads_per_object_threadgroup)
    ensure
      Metal.keep_alive({self, max_total_threads_per_object_threadgroup})
    end

    # -[MTLMeshRenderPipelineDescriptor maxTotalThreadsPerMeshThreadgroup]
    def max_total_threads_per_mesh_threadgroup : UInt64
      self.send("maxTotalThreadsPerMeshThreadgroup", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setMaxTotalThreadsPerMeshThreadgroup:]
    def max_total_threads_per_mesh_threadgroup=(max_total_threads_per_mesh_threadgroup : UInt64) : Nil
      self.send("setMaxTotalThreadsPerMeshThreadgroup:", Void, max_total_threads_per_mesh_threadgroup)
    ensure
      Metal.keep_alive({self, max_total_threads_per_mesh_threadgroup})
    end

    # -[MTLMeshRenderPipelineDescriptor objectThreadgroupSizeIsMultipleOfThreadExecutionWidth]
    def object_threadgroup_size_is_multiple_of_thread_execution_width : Bool
      self.send("objectThreadgroupSizeIsMultipleOfThreadExecutionWidth", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setObjectThreadgroupSizeIsMultipleOfThreadExecutionWidth:]
    def object_threadgroup_size_is_multiple_of_thread_execution_width=(object_threadgroup_size_is_multiple_of_thread_execution_width : Bool) : Nil
      self.send("setObjectThreadgroupSizeIsMultipleOfThreadExecutionWidth:", Void, object_threadgroup_size_is_multiple_of_thread_execution_width)
    ensure
      Metal.keep_alive({self, object_threadgroup_size_is_multiple_of_thread_execution_width})
    end

    # -[MTLMeshRenderPipelineDescriptor meshThreadgroupSizeIsMultipleOfThreadExecutionWidth]
    def mesh_threadgroup_size_is_multiple_of_thread_execution_width : Bool
      self.send("meshThreadgroupSizeIsMultipleOfThreadExecutionWidth", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setMeshThreadgroupSizeIsMultipleOfThreadExecutionWidth:]
    def mesh_threadgroup_size_is_multiple_of_thread_execution_width=(mesh_threadgroup_size_is_multiple_of_thread_execution_width : Bool) : Nil
      self.send("setMeshThreadgroupSizeIsMultipleOfThreadExecutionWidth:", Void, mesh_threadgroup_size_is_multiple_of_thread_execution_width)
    ensure
      Metal.keep_alive({self, mesh_threadgroup_size_is_multiple_of_thread_execution_width})
    end

    # -[MTLMeshRenderPipelineDescriptor payloadMemoryLength]
    def payload_memory_length : UInt64
      self.send("payloadMemoryLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setPayloadMemoryLength:]
    def payload_memory_length=(payload_memory_length : UInt64) : Nil
      self.send("setPayloadMemoryLength:", Void, payload_memory_length)
    ensure
      Metal.keep_alive({self, payload_memory_length})
    end

    # -[MTLMeshRenderPipelineDescriptor maxTotalThreadgroupsPerMeshGrid]
    def max_total_threadgroups_per_mesh_grid : UInt64
      self.send("maxTotalThreadgroupsPerMeshGrid", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setMaxTotalThreadgroupsPerMeshGrid:]
    def max_total_threadgroups_per_mesh_grid=(max_total_threadgroups_per_mesh_grid : UInt64) : Nil
      self.send("setMaxTotalThreadgroupsPerMeshGrid:", Void, max_total_threadgroups_per_mesh_grid)
    ensure
      Metal.keep_alive({self, max_total_threadgroups_per_mesh_grid})
    end

    # -[MTLMeshRenderPipelineDescriptor objectBuffers]
    def object_buffers : PipelineBufferDescriptorArray
      PipelineBufferDescriptorArray.from_native(self.send("objectBuffers", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor meshBuffers]
    def mesh_buffers : PipelineBufferDescriptorArray
      PipelineBufferDescriptorArray.from_native(self.send("meshBuffers", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor fragmentBuffers]
    def fragment_buffers : PipelineBufferDescriptorArray
      PipelineBufferDescriptorArray.from_native(self.send("fragmentBuffers", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor rasterSampleCount]
    def raster_sample_count : UInt64
      self.send("rasterSampleCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setRasterSampleCount:]
    def raster_sample_count=(raster_sample_count : UInt64) : Nil
      self.send("setRasterSampleCount:", Void, raster_sample_count)
    ensure
      Metal.keep_alive({self, raster_sample_count})
    end

    # -[MTLMeshRenderPipelineDescriptor isAlphaToCoverageEnabled]
    def alpha_to_coverage_enabled : Bool
      self.send("isAlphaToCoverageEnabled", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setAlphaToCoverageEnabled:]
    def alpha_to_coverage_enabled=(alpha_to_coverage_enabled : Bool) : Nil
      self.send("setAlphaToCoverageEnabled:", Void, alpha_to_coverage_enabled)
    ensure
      Metal.keep_alive({self, alpha_to_coverage_enabled})
    end

    # -[MTLMeshRenderPipelineDescriptor isAlphaToOneEnabled]
    def alpha_to_one_enabled : Bool
      self.send("isAlphaToOneEnabled", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setAlphaToOneEnabled:]
    def alpha_to_one_enabled=(alpha_to_one_enabled : Bool) : Nil
      self.send("setAlphaToOneEnabled:", Void, alpha_to_one_enabled)
    ensure
      Metal.keep_alive({self, alpha_to_one_enabled})
    end

    # -[MTLMeshRenderPipelineDescriptor isRasterizationEnabled]
    def rasterization_enabled : Bool
      self.send("isRasterizationEnabled", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setRasterizationEnabled:]
    def rasterization_enabled=(rasterization_enabled : Bool) : Nil
      self.send("setRasterizationEnabled:", Void, rasterization_enabled)
    ensure
      Metal.keep_alive({self, rasterization_enabled})
    end

    # -[MTLMeshRenderPipelineDescriptor maxVertexAmplificationCount]
    def max_vertex_amplification_count : UInt64
      self.send("maxVertexAmplificationCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setMaxVertexAmplificationCount:]
    def max_vertex_amplification_count=(max_vertex_amplification_count : UInt64) : Nil
      self.send("setMaxVertexAmplificationCount:", Void, max_vertex_amplification_count)
    ensure
      Metal.keep_alive({self, max_vertex_amplification_count})
    end

    # -[MTLMeshRenderPipelineDescriptor colorAttachments]
    def color_attachments : RenderPipelineColorAttachmentDescriptorArray
      RenderPipelineColorAttachmentDescriptorArray.from_native(self.send("colorAttachments", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor depthAttachmentPixelFormat]
    def depth_attachment_pixel_format : PixelFormat
      PixelFormat.new(self.send("depthAttachmentPixelFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setDepthAttachmentPixelFormat:]
    def depth_attachment_pixel_format=(depth_attachment_pixel_format : PixelFormat) : Nil
      self.send("setDepthAttachmentPixelFormat:", Void, depth_attachment_pixel_format.value)
    ensure
      Metal.keep_alive({self, depth_attachment_pixel_format})
    end

    # -[MTLMeshRenderPipelineDescriptor stencilAttachmentPixelFormat]
    def stencil_attachment_pixel_format : PixelFormat
      PixelFormat.new(self.send("stencilAttachmentPixelFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setStencilAttachmentPixelFormat:]
    def stencil_attachment_pixel_format=(stencil_attachment_pixel_format : PixelFormat) : Nil
      self.send("setStencilAttachmentPixelFormat:", Void, stencil_attachment_pixel_format.value)
    ensure
      Metal.keep_alive({self, stencil_attachment_pixel_format})
    end

    # -[MTLMeshRenderPipelineDescriptor supportIndirectCommandBuffers]
    def support_indirect_command_buffers : Bool
      self.send("supportIndirectCommandBuffers", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setSupportIndirectCommandBuffers:]
    def support_indirect_command_buffers=(support_indirect_command_buffers : Bool) : Nil
      self.send("setSupportIndirectCommandBuffers:", Void, support_indirect_command_buffers)
    ensure
      Metal.keep_alive({self, support_indirect_command_buffers})
    end

    # -[MTLMeshRenderPipelineDescriptor binaryArchives]
    def binary_archives : NativeArray(BinaryArchive) | Nil
      NativeArray(BinaryArchive).from_native(self.send("binaryArchives", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setBinaryArchives:]
    def binary_archives=(binary_archives : NativeArray(BinaryArchive) | Nil) : Nil
      self.send("setBinaryArchives:", Void, (binary_archives ? binary_archives.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, binary_archives})
    end

    # -[MTLMeshRenderPipelineDescriptor objectLinkedFunctions]
    def object_linked_functions : LinkedFunctions
      LinkedFunctions.from_native(self.send("objectLinkedFunctions", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setObjectLinkedFunctions:]
    def object_linked_functions=(object_linked_functions : LinkedFunctions | Nil) : Nil
      self.send("setObjectLinkedFunctions:", Void, (object_linked_functions ? object_linked_functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, object_linked_functions})
    end

    # -[MTLMeshRenderPipelineDescriptor meshLinkedFunctions]
    def mesh_linked_functions : LinkedFunctions
      LinkedFunctions.from_native(self.send("meshLinkedFunctions", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setMeshLinkedFunctions:]
    def mesh_linked_functions=(mesh_linked_functions : LinkedFunctions | Nil) : Nil
      self.send("setMeshLinkedFunctions:", Void, (mesh_linked_functions ? mesh_linked_functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, mesh_linked_functions})
    end

    # -[MTLMeshRenderPipelineDescriptor fragmentLinkedFunctions]
    def fragment_linked_functions : LinkedFunctions
      LinkedFunctions.from_native(self.send("fragmentLinkedFunctions", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setFragmentLinkedFunctions:]
    def fragment_linked_functions=(fragment_linked_functions : LinkedFunctions | Nil) : Nil
      self.send("setFragmentLinkedFunctions:", Void, (fragment_linked_functions ? fragment_linked_functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, fragment_linked_functions})
    end

    # -[MTLMeshRenderPipelineDescriptor shaderValidation]
    def shader_validation : ShaderValidation
      ShaderValidation.new(self.send("shaderValidation", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setShaderValidation:]
    def shader_validation=(shader_validation : ShaderValidation) : Nil
      self.send("setShaderValidation:", Void, shader_validation.value)
    ensure
      Metal.keep_alive({self, shader_validation})
    end

    # -[MTLMeshRenderPipelineDescriptor requiredThreadsPerObjectThreadgroup]
    def required_threads_per_object_threadgroup : LibMetal::Size
      self.send("requiredThreadsPerObjectThreadgroup", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setRequiredThreadsPerObjectThreadgroup:]
    def required_threads_per_object_threadgroup=(required_threads_per_object_threadgroup : LibMetal::Size) : Nil
      self.send("setRequiredThreadsPerObjectThreadgroup:", Void, required_threads_per_object_threadgroup)
    ensure
      Metal.keep_alive({self, required_threads_per_object_threadgroup})
    end

    # -[MTLMeshRenderPipelineDescriptor requiredThreadsPerMeshThreadgroup]
    def required_threads_per_mesh_threadgroup : LibMetal::Size
      self.send("requiredThreadsPerMeshThreadgroup", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMeshRenderPipelineDescriptor setRequiredThreadsPerMeshThreadgroup:]
    def required_threads_per_mesh_threadgroup=(required_threads_per_mesh_threadgroup : LibMetal::Size) : Nil
      self.send("setRequiredThreadsPerMeshThreadgroup:", Void, required_threads_per_mesh_threadgroup)
    ensure
      Metal.keep_alive({self, required_threads_per_mesh_threadgroup})
    end
  end

  class ParallelRenderCommandEncoder < CommandEncoder
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLParallelRenderCommandEncoder renderCommandEncoder]
    def render_command_encoder : RenderCommandEncoder | Nil
      RenderCommandEncoder.from_native(self.send("renderCommandEncoder", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLParallelRenderCommandEncoder setColorStoreAction:atIndex:]
    def set_color_store_action_at_index(store_action : StoreAction, color_attachment_index : UInt64) : Nil
      self.send("setColorStoreAction:atIndex:", Void, store_action.value, color_attachment_index)
    ensure
      Metal.keep_alive({self, store_action, color_attachment_index})
    end

    # -[MTLParallelRenderCommandEncoder setDepthStoreAction:]
    def set_depth_store_action(store_action : StoreAction) : Nil
      self.send("setDepthStoreAction:", Void, store_action.value)
    ensure
      Metal.keep_alive({self, store_action})
    end

    # -[MTLParallelRenderCommandEncoder setStencilStoreAction:]
    def set_stencil_store_action(store_action : StoreAction) : Nil
      self.send("setStencilStoreAction:", Void, store_action.value)
    ensure
      Metal.keep_alive({self, store_action})
    end

    # -[MTLParallelRenderCommandEncoder setColorStoreActionOptions:atIndex:]
    def set_color_store_action_options_at_index(store_action_options : StoreActionOptions, color_attachment_index : UInt64) : Nil
      self.send("setColorStoreActionOptions:atIndex:", Void, store_action_options.value, color_attachment_index)
    ensure
      Metal.keep_alive({self, store_action_options, color_attachment_index})
    end

    # -[MTLParallelRenderCommandEncoder setDepthStoreActionOptions:]
    def set_depth_store_action_options(store_action_options : StoreActionOptions) : Nil
      self.send("setDepthStoreActionOptions:", Void, store_action_options.value)
    ensure
      Metal.keep_alive({self, store_action_options})
    end

    # -[MTLParallelRenderCommandEncoder setStencilStoreActionOptions:]
    def set_stencil_store_action_options(store_action_options : StoreActionOptions) : Nil
      self.send("setStencilStoreActionOptions:", Void, store_action_options.value)
    ensure
      Metal.keep_alive({self, store_action_options})
    end
  end

  class SamplerDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLSamplerDescriptor"), owned: true)
    end

    # -[MTLSamplerDescriptor minFilter]
    def min_filter : SamplerMinMagFilter
      SamplerMinMagFilter.new(self.send("minFilter", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerDescriptor setMinFilter:]
    def min_filter=(min_filter : SamplerMinMagFilter) : Nil
      self.send("setMinFilter:", Void, min_filter.value)
    ensure
      Metal.keep_alive({self, min_filter})
    end

    # -[MTLSamplerDescriptor magFilter]
    def mag_filter : SamplerMinMagFilter
      SamplerMinMagFilter.new(self.send("magFilter", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerDescriptor setMagFilter:]
    def mag_filter=(mag_filter : SamplerMinMagFilter) : Nil
      self.send("setMagFilter:", Void, mag_filter.value)
    ensure
      Metal.keep_alive({self, mag_filter})
    end

    # -[MTLSamplerDescriptor mipFilter]
    def mip_filter : SamplerMipFilter
      SamplerMipFilter.new(self.send("mipFilter", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerDescriptor setMipFilter:]
    def mip_filter=(mip_filter : SamplerMipFilter) : Nil
      self.send("setMipFilter:", Void, mip_filter.value)
    ensure
      Metal.keep_alive({self, mip_filter})
    end

    # -[MTLSamplerDescriptor maxAnisotropy]
    def max_anisotropy : UInt64
      self.send("maxAnisotropy", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerDescriptor setMaxAnisotropy:]
    def max_anisotropy=(max_anisotropy : UInt64) : Nil
      self.send("setMaxAnisotropy:", Void, max_anisotropy)
    ensure
      Metal.keep_alive({self, max_anisotropy})
    end

    # -[MTLSamplerDescriptor sAddressMode]
    def s_address_mode : SamplerAddressMode
      SamplerAddressMode.new(self.send("sAddressMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerDescriptor setSAddressMode:]
    def s_address_mode=(s_address_mode : SamplerAddressMode) : Nil
      self.send("setSAddressMode:", Void, s_address_mode.value)
    ensure
      Metal.keep_alive({self, s_address_mode})
    end

    # -[MTLSamplerDescriptor tAddressMode]
    def t_address_mode : SamplerAddressMode
      SamplerAddressMode.new(self.send("tAddressMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerDescriptor setTAddressMode:]
    def t_address_mode=(t_address_mode : SamplerAddressMode) : Nil
      self.send("setTAddressMode:", Void, t_address_mode.value)
    ensure
      Metal.keep_alive({self, t_address_mode})
    end

    # -[MTLSamplerDescriptor rAddressMode]
    def r_address_mode : SamplerAddressMode
      SamplerAddressMode.new(self.send("rAddressMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerDescriptor setRAddressMode:]
    def r_address_mode=(r_address_mode : SamplerAddressMode) : Nil
      self.send("setRAddressMode:", Void, r_address_mode.value)
    ensure
      Metal.keep_alive({self, r_address_mode})
    end

    # -[MTLSamplerDescriptor borderColor]
    def border_color : SamplerBorderColor
      SamplerBorderColor.new(self.send("borderColor", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerDescriptor setBorderColor:]
    def border_color=(border_color : SamplerBorderColor) : Nil
      self.send("setBorderColor:", Void, border_color.value)
    ensure
      Metal.keep_alive({self, border_color})
    end

    # -[MTLSamplerDescriptor reductionMode]
    def reduction_mode : SamplerReductionMode
      SamplerReductionMode.new(self.send("reductionMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerDescriptor setReductionMode:]
    def reduction_mode=(reduction_mode : SamplerReductionMode) : Nil
      self.send("setReductionMode:", Void, reduction_mode.value)
    ensure
      Metal.keep_alive({self, reduction_mode})
    end

    # -[MTLSamplerDescriptor normalizedCoordinates]
    def normalized_coordinates : Bool
      self.send("normalizedCoordinates", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerDescriptor setNormalizedCoordinates:]
    def normalized_coordinates=(normalized_coordinates : Bool) : Nil
      self.send("setNormalizedCoordinates:", Void, normalized_coordinates)
    ensure
      Metal.keep_alive({self, normalized_coordinates})
    end

    # -[MTLSamplerDescriptor lodMinClamp]
    def lod_min_clamp : Float32
      self.send("lodMinClamp", Float32)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerDescriptor setLodMinClamp:]
    def lod_min_clamp=(lod_min_clamp : Float32) : Nil
      self.send("setLodMinClamp:", Void, lod_min_clamp)
    ensure
      Metal.keep_alive({self, lod_min_clamp})
    end

    # -[MTLSamplerDescriptor lodMaxClamp]
    def lod_max_clamp : Float32
      self.send("lodMaxClamp", Float32)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerDescriptor setLodMaxClamp:]
    def lod_max_clamp=(lod_max_clamp : Float32) : Nil
      self.send("setLodMaxClamp:", Void, lod_max_clamp)
    ensure
      Metal.keep_alive({self, lod_max_clamp})
    end

    # -[MTLSamplerDescriptor lodAverage]
    def lod_average : Bool
      self.send("lodAverage", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerDescriptor setLodAverage:]
    def lod_average=(lod_average : Bool) : Nil
      self.send("setLodAverage:", Void, lod_average)
    ensure
      Metal.keep_alive({self, lod_average})
    end

    # -[MTLSamplerDescriptor lodBias]
    def lod_bias : Float32
      self.send("lodBias", Float32)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerDescriptor setLodBias:]
    def lod_bias=(lod_bias : Float32) : Nil
      self.send("setLodBias:", Void, lod_bias)
    ensure
      Metal.keep_alive({self, lod_bias})
    end

    # -[MTLSamplerDescriptor compareFunction]
    def compare_function : CompareFunction
      CompareFunction.new(self.send("compareFunction", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerDescriptor setCompareFunction:]
    def compare_function=(compare_function : CompareFunction) : Nil
      self.send("setCompareFunction:", Void, compare_function.value)
    ensure
      Metal.keep_alive({self, compare_function})
    end

    # -[MTLSamplerDescriptor supportArgumentBuffers]
    def support_argument_buffers : Bool
      self.send("supportArgumentBuffers", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerDescriptor setSupportArgumentBuffers:]
    def support_argument_buffers=(support_argument_buffers : Bool) : Nil
      self.send("setSupportArgumentBuffers:", Void, support_argument_buffers)
    ensure
      Metal.keep_alive({self, support_argument_buffers})
    end

    # -[MTLSamplerDescriptor label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerDescriptor setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end
  end

  class SamplerState < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLSamplerState label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerState device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSamplerState gpuResourceID]
    def gpu_resource_id : LibMetal::ResourceID
      self.send("gpuResourceID", LibMetal::ResourceID)
    ensure
      Metal.keep_alive({self})
    end
  end

  class AccelerationStructureDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLAccelerationStructureDescriptor"), owned: true)
    end

    # -[MTLAccelerationStructureDescriptor usage]
    def usage : AccelerationStructureUsage
      AccelerationStructureUsage.new(self.send("usage", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureDescriptor setUsage:]
    def usage=(usage : AccelerationStructureUsage) : Nil
      self.send("setUsage:", Void, usage.value)
    ensure
      Metal.keep_alive({self, usage})
    end
  end

  class AccelerationStructureGeometryDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLAccelerationStructureGeometryDescriptor"), owned: true)
    end

    # -[MTLAccelerationStructureGeometryDescriptor intersectionFunctionTableOffset]
    def intersection_function_table_offset : UInt64
      self.send("intersectionFunctionTableOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureGeometryDescriptor setIntersectionFunctionTableOffset:]
    def intersection_function_table_offset=(intersection_function_table_offset : UInt64) : Nil
      self.send("setIntersectionFunctionTableOffset:", Void, intersection_function_table_offset)
    ensure
      Metal.keep_alive({self, intersection_function_table_offset})
    end

    # -[MTLAccelerationStructureGeometryDescriptor opaque]
    def opaque : Bool
      self.send("opaque", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureGeometryDescriptor setOpaque:]
    def opaque=(opaque : Bool) : Nil
      self.send("setOpaque:", Void, opaque)
    ensure
      Metal.keep_alive({self, opaque})
    end

    # -[MTLAccelerationStructureGeometryDescriptor allowDuplicateIntersectionFunctionInvocation]
    def allow_duplicate_intersection_function_invocation : Bool
      self.send("allowDuplicateIntersectionFunctionInvocation", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureGeometryDescriptor setAllowDuplicateIntersectionFunctionInvocation:]
    def allow_duplicate_intersection_function_invocation=(allow_duplicate_intersection_function_invocation : Bool) : Nil
      self.send("setAllowDuplicateIntersectionFunctionInvocation:", Void, allow_duplicate_intersection_function_invocation)
    ensure
      Metal.keep_alive({self, allow_duplicate_intersection_function_invocation})
    end

    # -[MTLAccelerationStructureGeometryDescriptor label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureGeometryDescriptor setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLAccelerationStructureGeometryDescriptor primitiveDataBuffer]
    def primitive_data_buffer : Buffer | Nil
      Buffer.from_native(self.send("primitiveDataBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureGeometryDescriptor setPrimitiveDataBuffer:]
    def primitive_data_buffer=(primitive_data_buffer : Buffer | Nil) : Nil
      self.send("setPrimitiveDataBuffer:", Void, (primitive_data_buffer ? primitive_data_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, primitive_data_buffer})
    end

    # -[MTLAccelerationStructureGeometryDescriptor primitiveDataBufferOffset]
    def primitive_data_buffer_offset : UInt64
      self.send("primitiveDataBufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureGeometryDescriptor setPrimitiveDataBufferOffset:]
    def primitive_data_buffer_offset=(primitive_data_buffer_offset : UInt64) : Nil
      self.send("setPrimitiveDataBufferOffset:", Void, primitive_data_buffer_offset)
    ensure
      Metal.keep_alive({self, primitive_data_buffer_offset})
    end

    # -[MTLAccelerationStructureGeometryDescriptor primitiveDataStride]
    def primitive_data_stride : UInt64
      self.send("primitiveDataStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureGeometryDescriptor setPrimitiveDataStride:]
    def primitive_data_stride=(primitive_data_stride : UInt64) : Nil
      self.send("setPrimitiveDataStride:", Void, primitive_data_stride)
    ensure
      Metal.keep_alive({self, primitive_data_stride})
    end

    # -[MTLAccelerationStructureGeometryDescriptor primitiveDataElementSize]
    def primitive_data_element_size : UInt64
      self.send("primitiveDataElementSize", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureGeometryDescriptor setPrimitiveDataElementSize:]
    def primitive_data_element_size=(primitive_data_element_size : UInt64) : Nil
      self.send("setPrimitiveDataElementSize:", Void, primitive_data_element_size)
    ensure
      Metal.keep_alive({self, primitive_data_element_size})
    end
  end

  class PrimitiveAccelerationStructureDescriptor < AccelerationStructureDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLPrimitiveAccelerationStructureDescriptor"), owned: true)
    end

    # +[MTLPrimitiveAccelerationStructureDescriptor descriptor]
    def self.descriptor : PrimitiveAccelerationStructureDescriptor
      PrimitiveAccelerationStructureDescriptor.from_native(Object.new(LibMetal.get_class("MTLPrimitiveAccelerationStructureDescriptor")).send("descriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLPrimitiveAccelerationStructureDescriptor geometryDescriptors]
    def geometry_descriptors : NativeArray(AccelerationStructureGeometryDescriptor) | Nil
      NativeArray(AccelerationStructureGeometryDescriptor).from_native(self.send("geometryDescriptors", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLPrimitiveAccelerationStructureDescriptor setGeometryDescriptors:]
    def geometry_descriptors=(geometry_descriptors : NativeArray(AccelerationStructureGeometryDescriptor) | Nil) : Nil
      self.send("setGeometryDescriptors:", Void, (geometry_descriptors ? geometry_descriptors.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, geometry_descriptors})
    end

    # -[MTLPrimitiveAccelerationStructureDescriptor motionStartBorderMode]
    def motion_start_border_mode : MotionBorderMode
      MotionBorderMode.new(self.send("motionStartBorderMode", UInt32))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLPrimitiveAccelerationStructureDescriptor setMotionStartBorderMode:]
    def motion_start_border_mode=(motion_start_border_mode : MotionBorderMode) : Nil
      self.send("setMotionStartBorderMode:", Void, motion_start_border_mode.value)
    ensure
      Metal.keep_alive({self, motion_start_border_mode})
    end

    # -[MTLPrimitiveAccelerationStructureDescriptor motionEndBorderMode]
    def motion_end_border_mode : MotionBorderMode
      MotionBorderMode.new(self.send("motionEndBorderMode", UInt32))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLPrimitiveAccelerationStructureDescriptor setMotionEndBorderMode:]
    def motion_end_border_mode=(motion_end_border_mode : MotionBorderMode) : Nil
      self.send("setMotionEndBorderMode:", Void, motion_end_border_mode.value)
    ensure
      Metal.keep_alive({self, motion_end_border_mode})
    end

    # -[MTLPrimitiveAccelerationStructureDescriptor motionStartTime]
    def motion_start_time : Float32
      self.send("motionStartTime", Float32)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLPrimitiveAccelerationStructureDescriptor setMotionStartTime:]
    def motion_start_time=(motion_start_time : Float32) : Nil
      self.send("setMotionStartTime:", Void, motion_start_time)
    ensure
      Metal.keep_alive({self, motion_start_time})
    end

    # -[MTLPrimitiveAccelerationStructureDescriptor motionEndTime]
    def motion_end_time : Float32
      self.send("motionEndTime", Float32)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLPrimitiveAccelerationStructureDescriptor setMotionEndTime:]
    def motion_end_time=(motion_end_time : Float32) : Nil
      self.send("setMotionEndTime:", Void, motion_end_time)
    ensure
      Metal.keep_alive({self, motion_end_time})
    end

    # -[MTLPrimitiveAccelerationStructureDescriptor motionKeyframeCount]
    def motion_keyframe_count : UInt64
      self.send("motionKeyframeCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLPrimitiveAccelerationStructureDescriptor setMotionKeyframeCount:]
    def motion_keyframe_count=(motion_keyframe_count : UInt64) : Nil
      self.send("setMotionKeyframeCount:", Void, motion_keyframe_count)
    ensure
      Metal.keep_alive({self, motion_keyframe_count})
    end
  end

  class AccelerationStructureTriangleGeometryDescriptor < AccelerationStructureGeometryDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLAccelerationStructureTriangleGeometryDescriptor"), owned: true)
    end

    # +[MTLAccelerationStructureTriangleGeometryDescriptor descriptor]
    def self.descriptor : AccelerationStructureTriangleGeometryDescriptor
      AccelerationStructureTriangleGeometryDescriptor.from_native(Object.new(LibMetal.get_class("MTLAccelerationStructureTriangleGeometryDescriptor")).send("descriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor vertexBuffer]
    def vertex_buffer : Buffer | Nil
      Buffer.from_native(self.send("vertexBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor setVertexBuffer:]
    def vertex_buffer=(vertex_buffer : Buffer | Nil) : Nil
      self.send("setVertexBuffer:", Void, (vertex_buffer ? vertex_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, vertex_buffer})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor vertexBufferOffset]
    def vertex_buffer_offset : UInt64
      self.send("vertexBufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor setVertexBufferOffset:]
    def vertex_buffer_offset=(vertex_buffer_offset : UInt64) : Nil
      self.send("setVertexBufferOffset:", Void, vertex_buffer_offset)
    ensure
      Metal.keep_alive({self, vertex_buffer_offset})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor vertexFormat]
    def vertex_format : AttributeFormat
      AttributeFormat.new(self.send("vertexFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor setVertexFormat:]
    def vertex_format=(vertex_format : AttributeFormat) : Nil
      self.send("setVertexFormat:", Void, vertex_format.value)
    ensure
      Metal.keep_alive({self, vertex_format})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor vertexStride]
    def vertex_stride : UInt64
      self.send("vertexStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor setVertexStride:]
    def vertex_stride=(vertex_stride : UInt64) : Nil
      self.send("setVertexStride:", Void, vertex_stride)
    ensure
      Metal.keep_alive({self, vertex_stride})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor indexBuffer]
    def index_buffer : Buffer | Nil
      Buffer.from_native(self.send("indexBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor setIndexBuffer:]
    def index_buffer=(index_buffer : Buffer | Nil) : Nil
      self.send("setIndexBuffer:", Void, (index_buffer ? index_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, index_buffer})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor indexBufferOffset]
    def index_buffer_offset : UInt64
      self.send("indexBufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor setIndexBufferOffset:]
    def index_buffer_offset=(index_buffer_offset : UInt64) : Nil
      self.send("setIndexBufferOffset:", Void, index_buffer_offset)
    ensure
      Metal.keep_alive({self, index_buffer_offset})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor indexType]
    def index_type : IndexType
      IndexType.new(self.send("indexType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor setIndexType:]
    def index_type=(index_type : IndexType) : Nil
      self.send("setIndexType:", Void, index_type.value)
    ensure
      Metal.keep_alive({self, index_type})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor triangleCount]
    def triangle_count : UInt64
      self.send("triangleCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor setTriangleCount:]
    def triangle_count=(triangle_count : UInt64) : Nil
      self.send("setTriangleCount:", Void, triangle_count)
    ensure
      Metal.keep_alive({self, triangle_count})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor transformationMatrixBuffer]
    def transformation_matrix_buffer : Buffer | Nil
      Buffer.from_native(self.send("transformationMatrixBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor setTransformationMatrixBuffer:]
    def transformation_matrix_buffer=(transformation_matrix_buffer : Buffer | Nil) : Nil
      self.send("setTransformationMatrixBuffer:", Void, (transformation_matrix_buffer ? transformation_matrix_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, transformation_matrix_buffer})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor transformationMatrixBufferOffset]
    def transformation_matrix_buffer_offset : UInt64
      self.send("transformationMatrixBufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor setTransformationMatrixBufferOffset:]
    def transformation_matrix_buffer_offset=(transformation_matrix_buffer_offset : UInt64) : Nil
      self.send("setTransformationMatrixBufferOffset:", Void, transformation_matrix_buffer_offset)
    ensure
      Metal.keep_alive({self, transformation_matrix_buffer_offset})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor transformationMatrixLayout]
    def transformation_matrix_layout : MatrixLayout
      MatrixLayout.new(self.send("transformationMatrixLayout", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureTriangleGeometryDescriptor setTransformationMatrixLayout:]
    def transformation_matrix_layout=(transformation_matrix_layout : MatrixLayout) : Nil
      self.send("setTransformationMatrixLayout:", Void, transformation_matrix_layout.value)
    ensure
      Metal.keep_alive({self, transformation_matrix_layout})
    end
  end

  class AccelerationStructureBoundingBoxGeometryDescriptor < AccelerationStructureGeometryDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLAccelerationStructureBoundingBoxGeometryDescriptor"), owned: true)
    end

    # +[MTLAccelerationStructureBoundingBoxGeometryDescriptor descriptor]
    def self.descriptor : AccelerationStructureBoundingBoxGeometryDescriptor
      AccelerationStructureBoundingBoxGeometryDescriptor.from_native(Object.new(LibMetal.get_class("MTLAccelerationStructureBoundingBoxGeometryDescriptor")).send("descriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLAccelerationStructureBoundingBoxGeometryDescriptor boundingBoxBuffer]
    def bounding_box_buffer : Buffer | Nil
      Buffer.from_native(self.send("boundingBoxBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureBoundingBoxGeometryDescriptor setBoundingBoxBuffer:]
    def bounding_box_buffer=(bounding_box_buffer : Buffer | Nil) : Nil
      self.send("setBoundingBoxBuffer:", Void, (bounding_box_buffer ? bounding_box_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, bounding_box_buffer})
    end

    # -[MTLAccelerationStructureBoundingBoxGeometryDescriptor boundingBoxBufferOffset]
    def bounding_box_buffer_offset : UInt64
      self.send("boundingBoxBufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureBoundingBoxGeometryDescriptor setBoundingBoxBufferOffset:]
    def bounding_box_buffer_offset=(bounding_box_buffer_offset : UInt64) : Nil
      self.send("setBoundingBoxBufferOffset:", Void, bounding_box_buffer_offset)
    ensure
      Metal.keep_alive({self, bounding_box_buffer_offset})
    end

    # -[MTLAccelerationStructureBoundingBoxGeometryDescriptor boundingBoxStride]
    def bounding_box_stride : UInt64
      self.send("boundingBoxStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureBoundingBoxGeometryDescriptor setBoundingBoxStride:]
    def bounding_box_stride=(bounding_box_stride : UInt64) : Nil
      self.send("setBoundingBoxStride:", Void, bounding_box_stride)
    ensure
      Metal.keep_alive({self, bounding_box_stride})
    end

    # -[MTLAccelerationStructureBoundingBoxGeometryDescriptor boundingBoxCount]
    def bounding_box_count : UInt64
      self.send("boundingBoxCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureBoundingBoxGeometryDescriptor setBoundingBoxCount:]
    def bounding_box_count=(bounding_box_count : UInt64) : Nil
      self.send("setBoundingBoxCount:", Void, bounding_box_count)
    ensure
      Metal.keep_alive({self, bounding_box_count})
    end
  end

  class MotionKeyframeData < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLMotionKeyframeData"), owned: true)
    end

    # +[MTLMotionKeyframeData data]
    def self.data : MotionKeyframeData
      MotionKeyframeData.from_native(Object.new(LibMetal.get_class("MTLMotionKeyframeData")).send("data", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLMotionKeyframeData buffer]
    def buffer : Buffer | Nil
      Buffer.from_native(self.send("buffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMotionKeyframeData setBuffer:]
    def buffer=(buffer : Buffer | Nil) : Nil
      self.send("setBuffer:", Void, (buffer ? buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, buffer})
    end

    # -[MTLMotionKeyframeData offset]
    def offset : UInt64
      self.send("offset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLMotionKeyframeData setOffset:]
    def offset=(offset : UInt64) : Nil
      self.send("setOffset:", Void, offset)
    ensure
      Metal.keep_alive({self, offset})
    end
  end

  class AccelerationStructureMotionTriangleGeometryDescriptor < AccelerationStructureGeometryDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLAccelerationStructureMotionTriangleGeometryDescriptor"), owned: true)
    end

    # +[MTLAccelerationStructureMotionTriangleGeometryDescriptor descriptor]
    def self.descriptor : AccelerationStructureMotionTriangleGeometryDescriptor
      AccelerationStructureMotionTriangleGeometryDescriptor.from_native(Object.new(LibMetal.get_class("MTLAccelerationStructureMotionTriangleGeometryDescriptor")).send("descriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor vertexBuffers]
    def vertex_buffers : NativeArray(MotionKeyframeData)
      NativeArray(MotionKeyframeData).from_native(self.send("vertexBuffers", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor setVertexBuffers:]
    def vertex_buffers=(vertex_buffers : NativeArray(MotionKeyframeData)) : Nil
      self.send("setVertexBuffers:", Void, vertex_buffers.to_unsafe)
    ensure
      Metal.keep_alive({self, vertex_buffers})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor vertexFormat]
    def vertex_format : AttributeFormat
      AttributeFormat.new(self.send("vertexFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor setVertexFormat:]
    def vertex_format=(vertex_format : AttributeFormat) : Nil
      self.send("setVertexFormat:", Void, vertex_format.value)
    ensure
      Metal.keep_alive({self, vertex_format})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor vertexStride]
    def vertex_stride : UInt64
      self.send("vertexStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor setVertexStride:]
    def vertex_stride=(vertex_stride : UInt64) : Nil
      self.send("setVertexStride:", Void, vertex_stride)
    ensure
      Metal.keep_alive({self, vertex_stride})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor indexBuffer]
    def index_buffer : Buffer | Nil
      Buffer.from_native(self.send("indexBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor setIndexBuffer:]
    def index_buffer=(index_buffer : Buffer | Nil) : Nil
      self.send("setIndexBuffer:", Void, (index_buffer ? index_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, index_buffer})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor indexBufferOffset]
    def index_buffer_offset : UInt64
      self.send("indexBufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor setIndexBufferOffset:]
    def index_buffer_offset=(index_buffer_offset : UInt64) : Nil
      self.send("setIndexBufferOffset:", Void, index_buffer_offset)
    ensure
      Metal.keep_alive({self, index_buffer_offset})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor indexType]
    def index_type : IndexType
      IndexType.new(self.send("indexType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor setIndexType:]
    def index_type=(index_type : IndexType) : Nil
      self.send("setIndexType:", Void, index_type.value)
    ensure
      Metal.keep_alive({self, index_type})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor triangleCount]
    def triangle_count : UInt64
      self.send("triangleCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor setTriangleCount:]
    def triangle_count=(triangle_count : UInt64) : Nil
      self.send("setTriangleCount:", Void, triangle_count)
    ensure
      Metal.keep_alive({self, triangle_count})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor transformationMatrixBuffer]
    def transformation_matrix_buffer : Buffer | Nil
      Buffer.from_native(self.send("transformationMatrixBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor setTransformationMatrixBuffer:]
    def transformation_matrix_buffer=(transformation_matrix_buffer : Buffer | Nil) : Nil
      self.send("setTransformationMatrixBuffer:", Void, (transformation_matrix_buffer ? transformation_matrix_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, transformation_matrix_buffer})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor transformationMatrixBufferOffset]
    def transformation_matrix_buffer_offset : UInt64
      self.send("transformationMatrixBufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor setTransformationMatrixBufferOffset:]
    def transformation_matrix_buffer_offset=(transformation_matrix_buffer_offset : UInt64) : Nil
      self.send("setTransformationMatrixBufferOffset:", Void, transformation_matrix_buffer_offset)
    ensure
      Metal.keep_alive({self, transformation_matrix_buffer_offset})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor transformationMatrixLayout]
    def transformation_matrix_layout : MatrixLayout
      MatrixLayout.new(self.send("transformationMatrixLayout", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionTriangleGeometryDescriptor setTransformationMatrixLayout:]
    def transformation_matrix_layout=(transformation_matrix_layout : MatrixLayout) : Nil
      self.send("setTransformationMatrixLayout:", Void, transformation_matrix_layout.value)
    ensure
      Metal.keep_alive({self, transformation_matrix_layout})
    end
  end

  class AccelerationStructureMotionBoundingBoxGeometryDescriptor < AccelerationStructureGeometryDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLAccelerationStructureMotionBoundingBoxGeometryDescriptor"), owned: true)
    end

    # +[MTLAccelerationStructureMotionBoundingBoxGeometryDescriptor descriptor]
    def self.descriptor : AccelerationStructureMotionBoundingBoxGeometryDescriptor
      AccelerationStructureMotionBoundingBoxGeometryDescriptor.from_native(Object.new(LibMetal.get_class("MTLAccelerationStructureMotionBoundingBoxGeometryDescriptor")).send("descriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLAccelerationStructureMotionBoundingBoxGeometryDescriptor boundingBoxBuffers]
    def bounding_box_buffers : NativeArray(MotionKeyframeData)
      NativeArray(MotionKeyframeData).from_native(self.send("boundingBoxBuffers", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionBoundingBoxGeometryDescriptor setBoundingBoxBuffers:]
    def bounding_box_buffers=(bounding_box_buffers : NativeArray(MotionKeyframeData)) : Nil
      self.send("setBoundingBoxBuffers:", Void, bounding_box_buffers.to_unsafe)
    ensure
      Metal.keep_alive({self, bounding_box_buffers})
    end

    # -[MTLAccelerationStructureMotionBoundingBoxGeometryDescriptor boundingBoxStride]
    def bounding_box_stride : UInt64
      self.send("boundingBoxStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionBoundingBoxGeometryDescriptor setBoundingBoxStride:]
    def bounding_box_stride=(bounding_box_stride : UInt64) : Nil
      self.send("setBoundingBoxStride:", Void, bounding_box_stride)
    ensure
      Metal.keep_alive({self, bounding_box_stride})
    end

    # -[MTLAccelerationStructureMotionBoundingBoxGeometryDescriptor boundingBoxCount]
    def bounding_box_count : UInt64
      self.send("boundingBoxCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionBoundingBoxGeometryDescriptor setBoundingBoxCount:]
    def bounding_box_count=(bounding_box_count : UInt64) : Nil
      self.send("setBoundingBoxCount:", Void, bounding_box_count)
    ensure
      Metal.keep_alive({self, bounding_box_count})
    end
  end

  class AccelerationStructureCurveGeometryDescriptor < AccelerationStructureGeometryDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLAccelerationStructureCurveGeometryDescriptor"), owned: true)
    end

    # +[MTLAccelerationStructureCurveGeometryDescriptor descriptor]
    def self.descriptor : AccelerationStructureCurveGeometryDescriptor
      AccelerationStructureCurveGeometryDescriptor.from_native(Object.new(LibMetal.get_class("MTLAccelerationStructureCurveGeometryDescriptor")).send("descriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor controlPointBuffer]
    def control_point_buffer : Buffer | Nil
      Buffer.from_native(self.send("controlPointBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor setControlPointBuffer:]
    def control_point_buffer=(control_point_buffer : Buffer | Nil) : Nil
      self.send("setControlPointBuffer:", Void, (control_point_buffer ? control_point_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, control_point_buffer})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor controlPointBufferOffset]
    def control_point_buffer_offset : UInt64
      self.send("controlPointBufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor setControlPointBufferOffset:]
    def control_point_buffer_offset=(control_point_buffer_offset : UInt64) : Nil
      self.send("setControlPointBufferOffset:", Void, control_point_buffer_offset)
    ensure
      Metal.keep_alive({self, control_point_buffer_offset})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor controlPointCount]
    def control_point_count : UInt64
      self.send("controlPointCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor setControlPointCount:]
    def control_point_count=(control_point_count : UInt64) : Nil
      self.send("setControlPointCount:", Void, control_point_count)
    ensure
      Metal.keep_alive({self, control_point_count})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor controlPointStride]
    def control_point_stride : UInt64
      self.send("controlPointStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor setControlPointStride:]
    def control_point_stride=(control_point_stride : UInt64) : Nil
      self.send("setControlPointStride:", Void, control_point_stride)
    ensure
      Metal.keep_alive({self, control_point_stride})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor controlPointFormat]
    def control_point_format : AttributeFormat
      AttributeFormat.new(self.send("controlPointFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor setControlPointFormat:]
    def control_point_format=(control_point_format : AttributeFormat) : Nil
      self.send("setControlPointFormat:", Void, control_point_format.value)
    ensure
      Metal.keep_alive({self, control_point_format})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor radiusBuffer]
    def radius_buffer : Buffer | Nil
      Buffer.from_native(self.send("radiusBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor setRadiusBuffer:]
    def radius_buffer=(radius_buffer : Buffer | Nil) : Nil
      self.send("setRadiusBuffer:", Void, (radius_buffer ? radius_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, radius_buffer})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor radiusBufferOffset]
    def radius_buffer_offset : UInt64
      self.send("radiusBufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor setRadiusBufferOffset:]
    def radius_buffer_offset=(radius_buffer_offset : UInt64) : Nil
      self.send("setRadiusBufferOffset:", Void, radius_buffer_offset)
    ensure
      Metal.keep_alive({self, radius_buffer_offset})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor radiusFormat]
    def radius_format : AttributeFormat
      AttributeFormat.new(self.send("radiusFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor setRadiusFormat:]
    def radius_format=(radius_format : AttributeFormat) : Nil
      self.send("setRadiusFormat:", Void, radius_format.value)
    ensure
      Metal.keep_alive({self, radius_format})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor radiusStride]
    def radius_stride : UInt64
      self.send("radiusStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor setRadiusStride:]
    def radius_stride=(radius_stride : UInt64) : Nil
      self.send("setRadiusStride:", Void, radius_stride)
    ensure
      Metal.keep_alive({self, radius_stride})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor indexBuffer]
    def index_buffer : Buffer | Nil
      Buffer.from_native(self.send("indexBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor setIndexBuffer:]
    def index_buffer=(index_buffer : Buffer | Nil) : Nil
      self.send("setIndexBuffer:", Void, (index_buffer ? index_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, index_buffer})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor indexBufferOffset]
    def index_buffer_offset : UInt64
      self.send("indexBufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor setIndexBufferOffset:]
    def index_buffer_offset=(index_buffer_offset : UInt64) : Nil
      self.send("setIndexBufferOffset:", Void, index_buffer_offset)
    ensure
      Metal.keep_alive({self, index_buffer_offset})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor indexType]
    def index_type : IndexType
      IndexType.new(self.send("indexType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor setIndexType:]
    def index_type=(index_type : IndexType) : Nil
      self.send("setIndexType:", Void, index_type.value)
    ensure
      Metal.keep_alive({self, index_type})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor segmentCount]
    def segment_count : UInt64
      self.send("segmentCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor setSegmentCount:]
    def segment_count=(segment_count : UInt64) : Nil
      self.send("setSegmentCount:", Void, segment_count)
    ensure
      Metal.keep_alive({self, segment_count})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor segmentControlPointCount]
    def segment_control_point_count : UInt64
      self.send("segmentControlPointCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor setSegmentControlPointCount:]
    def segment_control_point_count=(segment_control_point_count : UInt64) : Nil
      self.send("setSegmentControlPointCount:", Void, segment_control_point_count)
    ensure
      Metal.keep_alive({self, segment_control_point_count})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor curveType]
    def curve_type : CurveType
      CurveType.new(self.send("curveType", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor setCurveType:]
    def curve_type=(curve_type : CurveType) : Nil
      self.send("setCurveType:", Void, curve_type.value)
    ensure
      Metal.keep_alive({self, curve_type})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor curveBasis]
    def curve_basis : CurveBasis
      CurveBasis.new(self.send("curveBasis", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor setCurveBasis:]
    def curve_basis=(curve_basis : CurveBasis) : Nil
      self.send("setCurveBasis:", Void, curve_basis.value)
    ensure
      Metal.keep_alive({self, curve_basis})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor curveEndCaps]
    def curve_end_caps : CurveEndCaps
      CurveEndCaps.new(self.send("curveEndCaps", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureCurveGeometryDescriptor setCurveEndCaps:]
    def curve_end_caps=(curve_end_caps : CurveEndCaps) : Nil
      self.send("setCurveEndCaps:", Void, curve_end_caps.value)
    ensure
      Metal.keep_alive({self, curve_end_caps})
    end
  end

  class AccelerationStructureMotionCurveGeometryDescriptor < AccelerationStructureGeometryDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLAccelerationStructureMotionCurveGeometryDescriptor"), owned: true)
    end

    # +[MTLAccelerationStructureMotionCurveGeometryDescriptor descriptor]
    def self.descriptor : AccelerationStructureMotionCurveGeometryDescriptor
      AccelerationStructureMotionCurveGeometryDescriptor.from_native(Object.new(LibMetal.get_class("MTLAccelerationStructureMotionCurveGeometryDescriptor")).send("descriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor controlPointBuffers]
    def control_point_buffers : NativeArray(MotionKeyframeData)
      NativeArray(MotionKeyframeData).from_native(self.send("controlPointBuffers", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor setControlPointBuffers:]
    def control_point_buffers=(control_point_buffers : NativeArray(MotionKeyframeData)) : Nil
      self.send("setControlPointBuffers:", Void, control_point_buffers.to_unsafe)
    ensure
      Metal.keep_alive({self, control_point_buffers})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor controlPointCount]
    def control_point_count : UInt64
      self.send("controlPointCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor setControlPointCount:]
    def control_point_count=(control_point_count : UInt64) : Nil
      self.send("setControlPointCount:", Void, control_point_count)
    ensure
      Metal.keep_alive({self, control_point_count})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor controlPointStride]
    def control_point_stride : UInt64
      self.send("controlPointStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor setControlPointStride:]
    def control_point_stride=(control_point_stride : UInt64) : Nil
      self.send("setControlPointStride:", Void, control_point_stride)
    ensure
      Metal.keep_alive({self, control_point_stride})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor controlPointFormat]
    def control_point_format : AttributeFormat
      AttributeFormat.new(self.send("controlPointFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor setControlPointFormat:]
    def control_point_format=(control_point_format : AttributeFormat) : Nil
      self.send("setControlPointFormat:", Void, control_point_format.value)
    ensure
      Metal.keep_alive({self, control_point_format})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor radiusBuffers]
    def radius_buffers : NativeArray(MotionKeyframeData)
      NativeArray(MotionKeyframeData).from_native(self.send("radiusBuffers", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor setRadiusBuffers:]
    def radius_buffers=(radius_buffers : NativeArray(MotionKeyframeData)) : Nil
      self.send("setRadiusBuffers:", Void, radius_buffers.to_unsafe)
    ensure
      Metal.keep_alive({self, radius_buffers})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor radiusFormat]
    def radius_format : AttributeFormat
      AttributeFormat.new(self.send("radiusFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor setRadiusFormat:]
    def radius_format=(radius_format : AttributeFormat) : Nil
      self.send("setRadiusFormat:", Void, radius_format.value)
    ensure
      Metal.keep_alive({self, radius_format})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor radiusStride]
    def radius_stride : UInt64
      self.send("radiusStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor setRadiusStride:]
    def radius_stride=(radius_stride : UInt64) : Nil
      self.send("setRadiusStride:", Void, radius_stride)
    ensure
      Metal.keep_alive({self, radius_stride})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor indexBuffer]
    def index_buffer : Buffer | Nil
      Buffer.from_native(self.send("indexBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor setIndexBuffer:]
    def index_buffer=(index_buffer : Buffer | Nil) : Nil
      self.send("setIndexBuffer:", Void, (index_buffer ? index_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, index_buffer})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor indexBufferOffset]
    def index_buffer_offset : UInt64
      self.send("indexBufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor setIndexBufferOffset:]
    def index_buffer_offset=(index_buffer_offset : UInt64) : Nil
      self.send("setIndexBufferOffset:", Void, index_buffer_offset)
    ensure
      Metal.keep_alive({self, index_buffer_offset})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor indexType]
    def index_type : IndexType
      IndexType.new(self.send("indexType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor setIndexType:]
    def index_type=(index_type : IndexType) : Nil
      self.send("setIndexType:", Void, index_type.value)
    ensure
      Metal.keep_alive({self, index_type})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor segmentCount]
    def segment_count : UInt64
      self.send("segmentCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor setSegmentCount:]
    def segment_count=(segment_count : UInt64) : Nil
      self.send("setSegmentCount:", Void, segment_count)
    ensure
      Metal.keep_alive({self, segment_count})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor segmentControlPointCount]
    def segment_control_point_count : UInt64
      self.send("segmentControlPointCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor setSegmentControlPointCount:]
    def segment_control_point_count=(segment_control_point_count : UInt64) : Nil
      self.send("setSegmentControlPointCount:", Void, segment_control_point_count)
    ensure
      Metal.keep_alive({self, segment_control_point_count})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor curveType]
    def curve_type : CurveType
      CurveType.new(self.send("curveType", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor setCurveType:]
    def curve_type=(curve_type : CurveType) : Nil
      self.send("setCurveType:", Void, curve_type.value)
    ensure
      Metal.keep_alive({self, curve_type})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor curveBasis]
    def curve_basis : CurveBasis
      CurveBasis.new(self.send("curveBasis", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor setCurveBasis:]
    def curve_basis=(curve_basis : CurveBasis) : Nil
      self.send("setCurveBasis:", Void, curve_basis.value)
    ensure
      Metal.keep_alive({self, curve_basis})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor curveEndCaps]
    def curve_end_caps : CurveEndCaps
      CurveEndCaps.new(self.send("curveEndCaps", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructureMotionCurveGeometryDescriptor setCurveEndCaps:]
    def curve_end_caps=(curve_end_caps : CurveEndCaps) : Nil
      self.send("setCurveEndCaps:", Void, curve_end_caps.value)
    ensure
      Metal.keep_alive({self, curve_end_caps})
    end
  end

  class InstanceAccelerationStructureDescriptor < AccelerationStructureDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLInstanceAccelerationStructureDescriptor"), owned: true)
    end

    # +[MTLInstanceAccelerationStructureDescriptor descriptor]
    def self.descriptor : InstanceAccelerationStructureDescriptor
      InstanceAccelerationStructureDescriptor.from_native(Object.new(LibMetal.get_class("MTLInstanceAccelerationStructureDescriptor")).send("descriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLInstanceAccelerationStructureDescriptor instanceDescriptorBuffer]
    def instance_descriptor_buffer : Buffer | Nil
      Buffer.from_native(self.send("instanceDescriptorBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLInstanceAccelerationStructureDescriptor setInstanceDescriptorBuffer:]
    def instance_descriptor_buffer=(instance_descriptor_buffer : Buffer | Nil) : Nil
      self.send("setInstanceDescriptorBuffer:", Void, (instance_descriptor_buffer ? instance_descriptor_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, instance_descriptor_buffer})
    end

    # -[MTLInstanceAccelerationStructureDescriptor instanceDescriptorBufferOffset]
    def instance_descriptor_buffer_offset : UInt64
      self.send("instanceDescriptorBufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLInstanceAccelerationStructureDescriptor setInstanceDescriptorBufferOffset:]
    def instance_descriptor_buffer_offset=(instance_descriptor_buffer_offset : UInt64) : Nil
      self.send("setInstanceDescriptorBufferOffset:", Void, instance_descriptor_buffer_offset)
    ensure
      Metal.keep_alive({self, instance_descriptor_buffer_offset})
    end

    # -[MTLInstanceAccelerationStructureDescriptor instanceDescriptorStride]
    def instance_descriptor_stride : UInt64
      self.send("instanceDescriptorStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLInstanceAccelerationStructureDescriptor setInstanceDescriptorStride:]
    def instance_descriptor_stride=(instance_descriptor_stride : UInt64) : Nil
      self.send("setInstanceDescriptorStride:", Void, instance_descriptor_stride)
    ensure
      Metal.keep_alive({self, instance_descriptor_stride})
    end

    # -[MTLInstanceAccelerationStructureDescriptor instanceCount]
    def instance_count : UInt64
      self.send("instanceCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLInstanceAccelerationStructureDescriptor setInstanceCount:]
    def instance_count=(instance_count : UInt64) : Nil
      self.send("setInstanceCount:", Void, instance_count)
    ensure
      Metal.keep_alive({self, instance_count})
    end

    # -[MTLInstanceAccelerationStructureDescriptor instancedAccelerationStructures]
    def instanced_acceleration_structures : NativeArray(AccelerationStructure) | Nil
      NativeArray(AccelerationStructure).from_native(self.send("instancedAccelerationStructures", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLInstanceAccelerationStructureDescriptor setInstancedAccelerationStructures:]
    def instanced_acceleration_structures=(instanced_acceleration_structures : NativeArray(AccelerationStructure) | Nil) : Nil
      self.send("setInstancedAccelerationStructures:", Void, (instanced_acceleration_structures ? instanced_acceleration_structures.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, instanced_acceleration_structures})
    end

    # -[MTLInstanceAccelerationStructureDescriptor instanceDescriptorType]
    def instance_descriptor_type : AccelerationStructureInstanceDescriptorType
      AccelerationStructureInstanceDescriptorType.new(self.send("instanceDescriptorType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLInstanceAccelerationStructureDescriptor setInstanceDescriptorType:]
    def instance_descriptor_type=(instance_descriptor_type : AccelerationStructureInstanceDescriptorType) : Nil
      self.send("setInstanceDescriptorType:", Void, instance_descriptor_type.value)
    ensure
      Metal.keep_alive({self, instance_descriptor_type})
    end

    # -[MTLInstanceAccelerationStructureDescriptor motionTransformBuffer]
    def motion_transform_buffer : Buffer | Nil
      Buffer.from_native(self.send("motionTransformBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLInstanceAccelerationStructureDescriptor setMotionTransformBuffer:]
    def motion_transform_buffer=(motion_transform_buffer : Buffer | Nil) : Nil
      self.send("setMotionTransformBuffer:", Void, (motion_transform_buffer ? motion_transform_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, motion_transform_buffer})
    end

    # -[MTLInstanceAccelerationStructureDescriptor motionTransformBufferOffset]
    def motion_transform_buffer_offset : UInt64
      self.send("motionTransformBufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLInstanceAccelerationStructureDescriptor setMotionTransformBufferOffset:]
    def motion_transform_buffer_offset=(motion_transform_buffer_offset : UInt64) : Nil
      self.send("setMotionTransformBufferOffset:", Void, motion_transform_buffer_offset)
    ensure
      Metal.keep_alive({self, motion_transform_buffer_offset})
    end

    # -[MTLInstanceAccelerationStructureDescriptor motionTransformCount]
    def motion_transform_count : UInt64
      self.send("motionTransformCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLInstanceAccelerationStructureDescriptor setMotionTransformCount:]
    def motion_transform_count=(motion_transform_count : UInt64) : Nil
      self.send("setMotionTransformCount:", Void, motion_transform_count)
    ensure
      Metal.keep_alive({self, motion_transform_count})
    end

    # -[MTLInstanceAccelerationStructureDescriptor instanceTransformationMatrixLayout]
    def instance_transformation_matrix_layout : MatrixLayout
      MatrixLayout.new(self.send("instanceTransformationMatrixLayout", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLInstanceAccelerationStructureDescriptor setInstanceTransformationMatrixLayout:]
    def instance_transformation_matrix_layout=(instance_transformation_matrix_layout : MatrixLayout) : Nil
      self.send("setInstanceTransformationMatrixLayout:", Void, instance_transformation_matrix_layout.value)
    ensure
      Metal.keep_alive({self, instance_transformation_matrix_layout})
    end

    # -[MTLInstanceAccelerationStructureDescriptor motionTransformType]
    def motion_transform_type : TransformType
      TransformType.new(self.send("motionTransformType", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLInstanceAccelerationStructureDescriptor setMotionTransformType:]
    def motion_transform_type=(motion_transform_type : TransformType) : Nil
      self.send("setMotionTransformType:", Void, motion_transform_type.value)
    ensure
      Metal.keep_alive({self, motion_transform_type})
    end

    # -[MTLInstanceAccelerationStructureDescriptor motionTransformStride]
    def motion_transform_stride : UInt64
      self.send("motionTransformStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLInstanceAccelerationStructureDescriptor setMotionTransformStride:]
    def motion_transform_stride=(motion_transform_stride : UInt64) : Nil
      self.send("setMotionTransformStride:", Void, motion_transform_stride)
    ensure
      Metal.keep_alive({self, motion_transform_stride})
    end
  end

  class IndirectInstanceAccelerationStructureDescriptor < AccelerationStructureDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLIndirectInstanceAccelerationStructureDescriptor"), owned: true)
    end

    # +[MTLIndirectInstanceAccelerationStructureDescriptor descriptor]
    def self.descriptor : IndirectInstanceAccelerationStructureDescriptor
      IndirectInstanceAccelerationStructureDescriptor.from_native(Object.new(LibMetal.get_class("MTLIndirectInstanceAccelerationStructureDescriptor")).send("descriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor instanceDescriptorBuffer]
    def instance_descriptor_buffer : Buffer | Nil
      Buffer.from_native(self.send("instanceDescriptorBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor setInstanceDescriptorBuffer:]
    def instance_descriptor_buffer=(instance_descriptor_buffer : Buffer | Nil) : Nil
      self.send("setInstanceDescriptorBuffer:", Void, (instance_descriptor_buffer ? instance_descriptor_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, instance_descriptor_buffer})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor instanceDescriptorBufferOffset]
    def instance_descriptor_buffer_offset : UInt64
      self.send("instanceDescriptorBufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor setInstanceDescriptorBufferOffset:]
    def instance_descriptor_buffer_offset=(instance_descriptor_buffer_offset : UInt64) : Nil
      self.send("setInstanceDescriptorBufferOffset:", Void, instance_descriptor_buffer_offset)
    ensure
      Metal.keep_alive({self, instance_descriptor_buffer_offset})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor instanceDescriptorStride]
    def instance_descriptor_stride : UInt64
      self.send("instanceDescriptorStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor setInstanceDescriptorStride:]
    def instance_descriptor_stride=(instance_descriptor_stride : UInt64) : Nil
      self.send("setInstanceDescriptorStride:", Void, instance_descriptor_stride)
    ensure
      Metal.keep_alive({self, instance_descriptor_stride})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor maxInstanceCount]
    def max_instance_count : UInt64
      self.send("maxInstanceCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor setMaxInstanceCount:]
    def max_instance_count=(max_instance_count : UInt64) : Nil
      self.send("setMaxInstanceCount:", Void, max_instance_count)
    ensure
      Metal.keep_alive({self, max_instance_count})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor instanceCountBuffer]
    def instance_count_buffer : Buffer | Nil
      Buffer.from_native(self.send("instanceCountBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor setInstanceCountBuffer:]
    def instance_count_buffer=(instance_count_buffer : Buffer | Nil) : Nil
      self.send("setInstanceCountBuffer:", Void, (instance_count_buffer ? instance_count_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, instance_count_buffer})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor instanceCountBufferOffset]
    def instance_count_buffer_offset : UInt64
      self.send("instanceCountBufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor setInstanceCountBufferOffset:]
    def instance_count_buffer_offset=(instance_count_buffer_offset : UInt64) : Nil
      self.send("setInstanceCountBufferOffset:", Void, instance_count_buffer_offset)
    ensure
      Metal.keep_alive({self, instance_count_buffer_offset})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor instanceDescriptorType]
    def instance_descriptor_type : AccelerationStructureInstanceDescriptorType
      AccelerationStructureInstanceDescriptorType.new(self.send("instanceDescriptorType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor setInstanceDescriptorType:]
    def instance_descriptor_type=(instance_descriptor_type : AccelerationStructureInstanceDescriptorType) : Nil
      self.send("setInstanceDescriptorType:", Void, instance_descriptor_type.value)
    ensure
      Metal.keep_alive({self, instance_descriptor_type})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor motionTransformBuffer]
    def motion_transform_buffer : Buffer | Nil
      Buffer.from_native(self.send("motionTransformBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor setMotionTransformBuffer:]
    def motion_transform_buffer=(motion_transform_buffer : Buffer | Nil) : Nil
      self.send("setMotionTransformBuffer:", Void, (motion_transform_buffer ? motion_transform_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, motion_transform_buffer})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor motionTransformBufferOffset]
    def motion_transform_buffer_offset : UInt64
      self.send("motionTransformBufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor setMotionTransformBufferOffset:]
    def motion_transform_buffer_offset=(motion_transform_buffer_offset : UInt64) : Nil
      self.send("setMotionTransformBufferOffset:", Void, motion_transform_buffer_offset)
    ensure
      Metal.keep_alive({self, motion_transform_buffer_offset})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor maxMotionTransformCount]
    def max_motion_transform_count : UInt64
      self.send("maxMotionTransformCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor setMaxMotionTransformCount:]
    def max_motion_transform_count=(max_motion_transform_count : UInt64) : Nil
      self.send("setMaxMotionTransformCount:", Void, max_motion_transform_count)
    ensure
      Metal.keep_alive({self, max_motion_transform_count})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor motionTransformCountBuffer]
    def motion_transform_count_buffer : Buffer | Nil
      Buffer.from_native(self.send("motionTransformCountBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor setMotionTransformCountBuffer:]
    def motion_transform_count_buffer=(motion_transform_count_buffer : Buffer | Nil) : Nil
      self.send("setMotionTransformCountBuffer:", Void, (motion_transform_count_buffer ? motion_transform_count_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, motion_transform_count_buffer})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor motionTransformCountBufferOffset]
    def motion_transform_count_buffer_offset : UInt64
      self.send("motionTransformCountBufferOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor setMotionTransformCountBufferOffset:]
    def motion_transform_count_buffer_offset=(motion_transform_count_buffer_offset : UInt64) : Nil
      self.send("setMotionTransformCountBufferOffset:", Void, motion_transform_count_buffer_offset)
    ensure
      Metal.keep_alive({self, motion_transform_count_buffer_offset})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor instanceTransformationMatrixLayout]
    def instance_transformation_matrix_layout : MatrixLayout
      MatrixLayout.new(self.send("instanceTransformationMatrixLayout", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor setInstanceTransformationMatrixLayout:]
    def instance_transformation_matrix_layout=(instance_transformation_matrix_layout : MatrixLayout) : Nil
      self.send("setInstanceTransformationMatrixLayout:", Void, instance_transformation_matrix_layout.value)
    ensure
      Metal.keep_alive({self, instance_transformation_matrix_layout})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor motionTransformType]
    def motion_transform_type : TransformType
      TransformType.new(self.send("motionTransformType", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor setMotionTransformType:]
    def motion_transform_type=(motion_transform_type : TransformType) : Nil
      self.send("setMotionTransformType:", Void, motion_transform_type.value)
    ensure
      Metal.keep_alive({self, motion_transform_type})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor motionTransformStride]
    def motion_transform_stride : UInt64
      self.send("motionTransformStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectInstanceAccelerationStructureDescriptor setMotionTransformStride:]
    def motion_transform_stride=(motion_transform_stride : UInt64) : Nil
      self.send("setMotionTransformStride:", Void, motion_transform_stride)
    ensure
      Metal.keep_alive({self, motion_transform_stride})
    end
  end

  class AccelerationStructure < Resource
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLAccelerationStructure size]
    def size : UInt64
      self.send("size", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructure gpuResourceID]
    def gpu_resource_id : LibMetal::ResourceID
      self.send("gpuResourceID", LibMetal::ResourceID)
    ensure
      Metal.keep_alive({self})
    end
  end

  class HeapDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLHeapDescriptor"), owned: true)
    end

    # -[MTLHeapDescriptor size]
    def size : UInt64
      self.send("size", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLHeapDescriptor setSize:]
    def size=(size : UInt64) : Nil
      self.send("setSize:", Void, size)
    ensure
      Metal.keep_alive({self, size})
    end

    # -[MTLHeapDescriptor storageMode]
    def storage_mode : StorageMode
      StorageMode.new(self.send("storageMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLHeapDescriptor setStorageMode:]
    def storage_mode=(storage_mode : StorageMode) : Nil
      self.send("setStorageMode:", Void, storage_mode.value)
    ensure
      Metal.keep_alive({self, storage_mode})
    end

    # -[MTLHeapDescriptor cpuCacheMode]
    def cpu_cache_mode : CPUCacheMode
      CPUCacheMode.new(self.send("cpuCacheMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLHeapDescriptor setCpuCacheMode:]
    def cpu_cache_mode=(cpu_cache_mode : CPUCacheMode) : Nil
      self.send("setCpuCacheMode:", Void, cpu_cache_mode.value)
    ensure
      Metal.keep_alive({self, cpu_cache_mode})
    end

    # -[MTLHeapDescriptor sparsePageSize]
    def sparse_page_size : SparsePageSize
      SparsePageSize.new(self.send("sparsePageSize", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLHeapDescriptor setSparsePageSize:]
    def sparse_page_size=(sparse_page_size : SparsePageSize) : Nil
      self.send("setSparsePageSize:", Void, sparse_page_size.value)
    ensure
      Metal.keep_alive({self, sparse_page_size})
    end

    # -[MTLHeapDescriptor hazardTrackingMode]
    def hazard_tracking_mode : HazardTrackingMode
      HazardTrackingMode.new(self.send("hazardTrackingMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLHeapDescriptor setHazardTrackingMode:]
    def hazard_tracking_mode=(hazard_tracking_mode : HazardTrackingMode) : Nil
      self.send("setHazardTrackingMode:", Void, hazard_tracking_mode.value)
    ensure
      Metal.keep_alive({self, hazard_tracking_mode})
    end

    # -[MTLHeapDescriptor resourceOptions]
    def resource_options : ResourceOptions
      ResourceOptions.new(self.send("resourceOptions", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLHeapDescriptor setResourceOptions:]
    def resource_options=(resource_options : ResourceOptions) : Nil
      self.send("setResourceOptions:", Void, resource_options.value)
    ensure
      Metal.keep_alive({self, resource_options})
    end

    # -[MTLHeapDescriptor type]
    def type_ : HeapType
      HeapType.new(self.send("type", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLHeapDescriptor setType:]
    def type=(type_ : HeapType) : Nil
      self.send("setType:", Void, type_.value)
    ensure
      Metal.keep_alive({self, type_})
    end

    # -[MTLHeapDescriptor maxCompatiblePlacementSparsePageSize]
    def max_compatible_placement_sparse_page_size : SparsePageSize
      SparsePageSize.new(self.send("maxCompatiblePlacementSparsePageSize", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLHeapDescriptor setMaxCompatiblePlacementSparsePageSize:]
    def max_compatible_placement_sparse_page_size=(max_compatible_placement_sparse_page_size : SparsePageSize) : Nil
      self.send("setMaxCompatiblePlacementSparsePageSize:", Void, max_compatible_placement_sparse_page_size.value)
    ensure
      Metal.keep_alive({self, max_compatible_placement_sparse_page_size})
    end
  end

  class Heap < Allocation
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLHeap maxAvailableSizeWithAlignment:]
    def max_available_size_with_alignment(alignment : UInt64) : UInt64
      self.send("maxAvailableSizeWithAlignment:", UInt64, alignment)
    ensure
      Metal.keep_alive({self, alignment})
    end

    # -[MTLHeap newBufferWithLength:options:]
    def new_buffer_with_length_options(length : UInt64, options : ResourceOptions) : Buffer | Nil
      Buffer.from_native(self.send("newBufferWithLength:options:", Pointer(Void), length, options.value), owned: true)
    ensure
      Metal.keep_alive({self, length, options})
    end

    # -[MTLHeap newTextureWithDescriptor:]
    def new_texture_with_descriptor(descriptor : TextureDescriptor) : Texture | Nil
      Texture.from_native(self.send("newTextureWithDescriptor:", Pointer(Void), descriptor.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLHeap setPurgeableState:]
    def set_purgeable_state(state : PurgeableState) : PurgeableState
      PurgeableState.new(self.send("setPurgeableState:", UInt64, state.value))
    ensure
      Metal.keep_alive({self, state})
    end

    # -[MTLHeap newBufferWithLength:options:offset:]
    def new_buffer_with_length_options_offset(length : UInt64, options : ResourceOptions, offset : UInt64) : Buffer | Nil
      Buffer.from_native(self.send("newBufferWithLength:options:offset:", Pointer(Void), length, options.value, offset), owned: true)
    ensure
      Metal.keep_alive({self, length, options, offset})
    end

    # -[MTLHeap newTextureWithDescriptor:offset:]
    def new_texture_with_descriptor_offset(descriptor : TextureDescriptor, offset : UInt64) : Texture | Nil
      Texture.from_native(self.send("newTextureWithDescriptor:offset:", Pointer(Void), descriptor.to_unsafe, offset), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, offset})
    end

    # -[MTLHeap newAccelerationStructureWithSize:]
    def new_acceleration_structure_with_size(size : UInt64) : AccelerationStructure | Nil
      AccelerationStructure.from_native(self.send("newAccelerationStructureWithSize:", Pointer(Void), size), owned: true)
    ensure
      Metal.keep_alive({self, size})
    end

    # -[MTLHeap newAccelerationStructureWithDescriptor:]
    def new_acceleration_structure_with_descriptor(descriptor : AccelerationStructureDescriptor) : AccelerationStructure | Nil
      AccelerationStructure.from_native(self.send("newAccelerationStructureWithDescriptor:", Pointer(Void), descriptor.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTLHeap newAccelerationStructureWithSize:offset:]
    def new_acceleration_structure_with_size_offset(size : UInt64, offset : UInt64) : AccelerationStructure | Nil
      AccelerationStructure.from_native(self.send("newAccelerationStructureWithSize:offset:", Pointer(Void), size, offset), owned: true)
    ensure
      Metal.keep_alive({self, size, offset})
    end

    # -[MTLHeap newAccelerationStructureWithDescriptor:offset:]
    def new_acceleration_structure_with_descriptor_offset(descriptor : AccelerationStructureDescriptor, offset : UInt64) : AccelerationStructure | Nil
      AccelerationStructure.from_native(self.send("newAccelerationStructureWithDescriptor:offset:", Pointer(Void), descriptor.to_unsafe, offset), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, offset})
    end

    # -[MTLHeap label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLHeap setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLHeap device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLHeap storageMode]
    def storage_mode : StorageMode
      StorageMode.new(self.send("storageMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLHeap cpuCacheMode]
    def cpu_cache_mode : CPUCacheMode
      CPUCacheMode.new(self.send("cpuCacheMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLHeap hazardTrackingMode]
    def hazard_tracking_mode : HazardTrackingMode
      HazardTrackingMode.new(self.send("hazardTrackingMode", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLHeap resourceOptions]
    def resource_options : ResourceOptions
      ResourceOptions.new(self.send("resourceOptions", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLHeap size]
    def size : UInt64
      self.send("size", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLHeap usedSize]
    def used_size : UInt64
      self.send("usedSize", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLHeap currentAllocatedSize]
    def current_allocated_size : UInt64
      self.send("currentAllocatedSize", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLHeap type]
    def type_ : HeapType
      HeapType.new(self.send("type", Int64))
    ensure
      Metal.keep_alive({self})
    end
  end

  class ArgumentEncoder < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLArgumentEncoder setArgumentBuffer:offset:]
    def set_argument_buffer_offset(argument_buffer : Buffer | Nil, offset : UInt64) : Nil
      self.recording_owner = argument_buffer
      self.send("setArgumentBuffer:offset:", Void, (argument_buffer ? argument_buffer.to_unsafe : Pointer(Void).null), offset)
    ensure
      Metal.keep_alive({self, argument_buffer, offset})
    end

    # -[MTLArgumentEncoder setArgumentBuffer:startOffset:arrayElement:]
    def set_argument_buffer_start_offset_array_element(argument_buffer : Buffer | Nil, start_offset : UInt64, array_element : UInt64) : Nil
      self.recording_owner = argument_buffer
      self.send("setArgumentBuffer:startOffset:arrayElement:", Void, (argument_buffer ? argument_buffer.to_unsafe : Pointer(Void).null), start_offset, array_element)
    ensure
      Metal.keep_alive({self, argument_buffer, start_offset, array_element})
    end

    # -[MTLArgumentEncoder setBuffer:offset:atIndex:]
    def set_buffer_offset_at_index(buffer : Buffer | Nil, offset : UInt64, index : UInt64) : Nil
      retain_encoded(buffer)
      self.send("setBuffer:offset:atIndex:", Void, (buffer ? buffer.to_unsafe : Pointer(Void).null), offset, index)
    ensure
      Metal.keep_alive({self, buffer, offset, index})
    end

    # -[MTLArgumentEncoder setBuffers:offsets:withRange:]
    def set_buffers_offsets_with_range(buffers : ObjectPointer(Buffer), offsets : Pointer(UInt64), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(buffers[index]) }
      self.send("setBuffers:offsets:withRange:", Void, buffers.to_unsafe, offsets, range)
    ensure
      Metal.keep_alive({self, buffers, offsets, range})
    end

    # -[MTLArgumentEncoder setTexture:atIndex:]
    def set_texture_at_index(texture : Texture | Nil, index : UInt64) : Nil
      retain_encoded(texture)
      self.send("setTexture:atIndex:", Void, (texture ? texture.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, texture, index})
    end

    # -[MTLArgumentEncoder setTextures:withRange:]
    def set_textures_with_range(textures : ObjectPointer(Texture), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(textures[index]) }
      self.send("setTextures:withRange:", Void, textures.to_unsafe, range)
    ensure
      Metal.keep_alive({self, textures, range})
    end

    # -[MTLArgumentEncoder setSamplerState:atIndex:]
    def set_sampler_state_at_index(sampler : SamplerState | Nil, index : UInt64) : Nil
      retain_encoded(sampler)
      self.send("setSamplerState:atIndex:", Void, (sampler ? sampler.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, sampler, index})
    end

    # -[MTLArgumentEncoder setSamplerStates:withRange:]
    def set_sampler_states_with_range(samplers : ObjectPointer(SamplerState), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(samplers[index]) }
      self.send("setSamplerStates:withRange:", Void, samplers.to_unsafe, range)
    ensure
      Metal.keep_alive({self, samplers, range})
    end

    # -[MTLArgumentEncoder constantDataAtIndex:]
    def constant_data_at_index(index : UInt64) : Pointer(Void)
      self.send("constantDataAtIndex:", Pointer(Void), index)
    ensure
      Metal.keep_alive({self, index})
    end

    # -[MTLArgumentEncoder setRenderPipelineState:atIndex:]
    def set_render_pipeline_state_at_index(pipeline : RenderPipelineState | Nil, index : UInt64) : Nil
      retain_encoded(pipeline)
      self.send("setRenderPipelineState:atIndex:", Void, (pipeline ? pipeline.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, pipeline, index})
    end

    # -[MTLArgumentEncoder setRenderPipelineStates:withRange:]
    def set_render_pipeline_states_with_range(pipelines : ObjectPointer(RenderPipelineState), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(pipelines[index]) }
      self.send("setRenderPipelineStates:withRange:", Void, pipelines.to_unsafe, range)
    ensure
      Metal.keep_alive({self, pipelines, range})
    end

    # -[MTLArgumentEncoder setComputePipelineState:atIndex:]
    def set_compute_pipeline_state_at_index(pipeline : ComputePipelineState | Nil, index : UInt64) : Nil
      retain_encoded(pipeline)
      self.send("setComputePipelineState:atIndex:", Void, (pipeline ? pipeline.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, pipeline, index})
    end

    # -[MTLArgumentEncoder setComputePipelineStates:withRange:]
    def set_compute_pipeline_states_with_range(pipelines : ObjectPointer(ComputePipelineState), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(pipelines[index]) }
      self.send("setComputePipelineStates:withRange:", Void, pipelines.to_unsafe, range)
    ensure
      Metal.keep_alive({self, pipelines, range})
    end

    # -[MTLArgumentEncoder setIndirectCommandBuffer:atIndex:]
    def set_indirect_command_buffer_at_index(indirect_command_buffer : IndirectCommandBuffer | Nil, index : UInt64) : Nil
      retain_encoded(indirect_command_buffer)
      self.send("setIndirectCommandBuffer:atIndex:", Void, (indirect_command_buffer ? indirect_command_buffer.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, indirect_command_buffer, index})
    end

    # -[MTLArgumentEncoder setIndirectCommandBuffers:withRange:]
    def set_indirect_command_buffers_with_range(buffers : ObjectPointer(IndirectCommandBuffer), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(buffers[index]) }
      self.send("setIndirectCommandBuffers:withRange:", Void, buffers.to_unsafe, range)
    ensure
      Metal.keep_alive({self, buffers, range})
    end

    # -[MTLArgumentEncoder setAccelerationStructure:atIndex:]
    def set_acceleration_structure_at_index(acceleration_structure : AccelerationStructure | Nil, index : UInt64) : Nil
      retain_encoded(acceleration_structure)
      self.send("setAccelerationStructure:atIndex:", Void, (acceleration_structure ? acceleration_structure.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, acceleration_structure, index})
    end

    # -[MTLArgumentEncoder newArgumentEncoderForBufferAtIndex:]
    def new_argument_encoder_for_buffer_at_index(index : UInt64) : ArgumentEncoder | Nil
      ArgumentEncoder.from_native(self.send("newArgumentEncoderForBufferAtIndex:", Pointer(Void), index), owned: true)
    ensure
      Metal.keep_alive({self, index})
    end

    # -[MTLArgumentEncoder setVisibleFunctionTable:atIndex:]
    def set_visible_function_table_at_index(visible_function_table : VisibleFunctionTable | Nil, index : UInt64) : Nil
      retain_encoded(visible_function_table)
      self.send("setVisibleFunctionTable:atIndex:", Void, (visible_function_table ? visible_function_table.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, visible_function_table, index})
    end

    # -[MTLArgumentEncoder setVisibleFunctionTables:withRange:]
    def set_visible_function_tables_with_range(visible_function_tables : ObjectPointer(VisibleFunctionTable), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(visible_function_tables[index]) }
      self.send("setVisibleFunctionTables:withRange:", Void, visible_function_tables.to_unsafe, range)
    ensure
      Metal.keep_alive({self, visible_function_tables, range})
    end

    # -[MTLArgumentEncoder setIntersectionFunctionTable:atIndex:]
    def set_intersection_function_table_at_index(intersection_function_table : IntersectionFunctionTable | Nil, index : UInt64) : Nil
      retain_encoded(intersection_function_table)
      self.send("setIntersectionFunctionTable:atIndex:", Void, (intersection_function_table ? intersection_function_table.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, intersection_function_table, index})
    end

    # -[MTLArgumentEncoder setIntersectionFunctionTables:withRange:]
    def set_intersection_function_tables_with_range(intersection_function_tables : ObjectPointer(IntersectionFunctionTable), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(intersection_function_tables[index]) }
      self.send("setIntersectionFunctionTables:withRange:", Void, intersection_function_tables.to_unsafe, range)
    ensure
      Metal.keep_alive({self, intersection_function_tables, range})
    end

    # -[MTLArgumentEncoder setDepthStencilState:atIndex:]
    def set_depth_stencil_state_at_index(depth_stencil_state : DepthStencilState | Nil, index : UInt64) : Nil
      retain_encoded(depth_stencil_state)
      self.send("setDepthStencilState:atIndex:", Void, (depth_stencil_state ? depth_stencil_state.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, depth_stencil_state, index})
    end

    # -[MTLArgumentEncoder setDepthStencilStates:withRange:]
    def set_depth_stencil_states_with_range(depth_stencil_states : ObjectPointer(DepthStencilState), range : LibMetal::Range) : Nil
      range.length.times { |index| retain_encoded(depth_stencil_states[index]) }
      self.send("setDepthStencilStates:withRange:", Void, depth_stencil_states.to_unsafe, range)
    ensure
      Metal.keep_alive({self, depth_stencil_states, range})
    end

    # -[MTLArgumentEncoder device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgumentEncoder label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgumentEncoder setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLArgumentEncoder encodedLength]
    def encoded_length : UInt64
      self.send("encodedLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLArgumentEncoder alignment]
    def alignment : UInt64
      self.send("alignment", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class Metal4CommandEncoder < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTL4CommandEncoder barrierAfterQueueStages:beforeStages:visibilityOptions:]
    def barrier_after_queue_stages_before_stages_visibility_options(after_queue_stages : Stages, before_stages : Stages, visibility_options : Metal4VisibilityOptions) : Nil
      self.send("barrierAfterQueueStages:beforeStages:visibilityOptions:", Void, after_queue_stages.value, before_stages.value, visibility_options.value)
    ensure
      Metal.keep_alive({self, after_queue_stages, before_stages, visibility_options})
    end

    # -[MTL4CommandEncoder barrierAfterStages:beforeQueueStages:visibilityOptions:]
    def barrier_after_stages_before_queue_stages_visibility_options(after_stages : Stages, before_queue_stages : Stages, visibility_options : Metal4VisibilityOptions) : Nil
      self.send("barrierAfterStages:beforeQueueStages:visibilityOptions:", Void, after_stages.value, before_queue_stages.value, visibility_options.value)
    ensure
      Metal.keep_alive({self, after_stages, before_queue_stages, visibility_options})
    end

    # -[MTL4CommandEncoder barrierAfterEncoderStages:beforeEncoderStages:visibilityOptions:]
    def barrier_after_encoder_stages_before_encoder_stages_visibility_options(after_encoder_stages : Stages, before_encoder_stages : Stages, visibility_options : Metal4VisibilityOptions) : Nil
      self.send("barrierAfterEncoderStages:beforeEncoderStages:visibilityOptions:", Void, after_encoder_stages.value, before_encoder_stages.value, visibility_options.value)
    ensure
      Metal.keep_alive({self, after_encoder_stages, before_encoder_stages, visibility_options})
    end

    # -[MTL4CommandEncoder updateFence:afterEncoderStages:]
    def update_fence_after_encoder_stages(fence : Fence, after_encoder_stages : Stages) : Nil
      retain_encoded(fence)
      self.send("updateFence:afterEncoderStages:", Void, fence.to_unsafe, after_encoder_stages.value)
    ensure
      Metal.keep_alive({self, fence, after_encoder_stages})
    end

    # -[MTL4CommandEncoder waitForFence:beforeEncoderStages:]
    def wait_for_fence_before_encoder_stages(fence : Fence, before_encoder_stages : Stages) : Nil
      retain_encoded(fence)
      self.send("waitForFence:beforeEncoderStages:", Void, fence.to_unsafe, before_encoder_stages.value)
    ensure
      Metal.keep_alive({self, fence, before_encoder_stages})
    end

    # -[MTL4CommandEncoder insertDebugSignpost:]
    def insert_debug_signpost(string : String) : Nil
      self.send("insertDebugSignpost:", Void, Object.string_handle(string))
    ensure
      Metal.keep_alive({self, string})
    end

    # -[MTL4CommandEncoder pushDebugGroup:]
    def push_debug_group(string : String) : Nil
      self.send("pushDebugGroup:", Void, Object.string_handle(string))
    ensure
      Metal.keep_alive({self, string})
    end

    # -[MTL4CommandEncoder popDebugGroup]
    def pop_debug_group : Nil
      self.send("popDebugGroup", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommandEncoder endEncoding]
    def end_encoding : Nil
      self.send("endEncoding", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommandEncoder label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommandEncoder setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTL4CommandEncoder commandBuffer]
    def command_buffer : Metal4CommandBuffer | Nil
      Metal4CommandBuffer.from_native(self.send("commandBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end
  end

  class Metal4RenderCommandEncoder < Metal4CommandEncoder
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTL4RenderCommandEncoder setColorAttachmentMap:]
    def set_color_attachment_map(mapping : LogicalToPhysicalColorAttachmentMap | Nil) : Nil
      retain_encoded(mapping)
      self.send("setColorAttachmentMap:", Void, (mapping ? mapping.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, mapping})
    end

    # -[MTL4RenderCommandEncoder setRenderPipelineState:]
    def set_render_pipeline_state(pipeline_state : RenderPipelineState) : Nil
      retain_encoded(pipeline_state)
      self.send("setRenderPipelineState:", Void, pipeline_state.to_unsafe)
    ensure
      Metal.keep_alive({self, pipeline_state})
    end

    # -[MTL4RenderCommandEncoder setViewport:]
    def set_viewport(viewport : LibMetal::Viewport) : Nil
      self.send("setViewport:", Void, viewport)
    ensure
      Metal.keep_alive({self, viewport})
    end

    # -[MTL4RenderCommandEncoder setViewports:count:]
    def set_viewports_count(viewports : Pointer(LibMetal::Viewport), count : UInt64) : Nil
      self.send("setViewports:count:", Void, viewports, count)
    ensure
      Metal.keep_alive({self, viewports, count})
    end

    # -[MTL4RenderCommandEncoder setVertexAmplificationCount:viewMappings:]
    def set_vertex_amplification_count_view_mappings(count : UInt64, view_mappings : Pointer(LibMetal::VertexAmplificationViewMapping)) : Nil
      self.send("setVertexAmplificationCount:viewMappings:", Void, count, view_mappings)
    ensure
      Metal.keep_alive({self, count, view_mappings})
    end

    # -[MTL4RenderCommandEncoder setCullMode:]
    def set_cull_mode(cull_mode : CullMode) : Nil
      self.send("setCullMode:", Void, cull_mode.value)
    ensure
      Metal.keep_alive({self, cull_mode})
    end

    # -[MTL4RenderCommandEncoder setDepthClipMode:]
    def set_depth_clip_mode(depth_clip_mode : DepthClipMode) : Nil
      self.send("setDepthClipMode:", Void, depth_clip_mode.value)
    ensure
      Metal.keep_alive({self, depth_clip_mode})
    end

    # -[MTL4RenderCommandEncoder setDepthBias:slopeScale:clamp:]
    def set_depth_bias_slope_scale_clamp(depth_bias : Float32, slope_scale : Float32, clamp : Float32) : Nil
      self.send("setDepthBias:slopeScale:clamp:", Void, depth_bias, slope_scale, clamp)
    ensure
      Metal.keep_alive({self, depth_bias, slope_scale, clamp})
    end

    # -[MTL4RenderCommandEncoder setDepthTestMinBound:maxBound:]
    def set_depth_test_min_bound_max_bound(min_bound : Float32, max_bound : Float32) : Nil
      self.send("setDepthTestMinBound:maxBound:", Void, min_bound, max_bound)
    ensure
      Metal.keep_alive({self, min_bound, max_bound})
    end

    # -[MTL4RenderCommandEncoder setScissorRect:]
    def set_scissor_rect(rect : LibMetal::ScissorRect) : Nil
      self.send("setScissorRect:", Void, rect)
    ensure
      Metal.keep_alive({self, rect})
    end

    # -[MTL4RenderCommandEncoder setScissorRects:count:]
    def set_scissor_rects_count(scissor_rects : Pointer(LibMetal::ScissorRect), count : UInt64) : Nil
      self.send("setScissorRects:count:", Void, scissor_rects, count)
    ensure
      Metal.keep_alive({self, scissor_rects, count})
    end

    # -[MTL4RenderCommandEncoder setTriangleFillMode:]
    def set_triangle_fill_mode(fill_mode : TriangleFillMode) : Nil
      self.send("setTriangleFillMode:", Void, fill_mode.value)
    ensure
      Metal.keep_alive({self, fill_mode})
    end

    # -[MTL4RenderCommandEncoder setBlendColorRed:green:blue:alpha:]
    def set_blend_color_red_green_blue_alpha(red : Float32, green : Float32, blue : Float32, alpha : Float32) : Nil
      self.send("setBlendColorRed:green:blue:alpha:", Void, red, green, blue, alpha)
    ensure
      Metal.keep_alive({self, red, green, blue, alpha})
    end

    # -[MTL4RenderCommandEncoder setDepthStencilState:]
    def set_depth_stencil_state(depth_stencil_state : DepthStencilState | Nil) : Nil
      retain_encoded(depth_stencil_state)
      self.send("setDepthStencilState:", Void, (depth_stencil_state ? depth_stencil_state.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, depth_stencil_state})
    end

    # -[MTL4RenderCommandEncoder setStencilReferenceValue:]
    def set_stencil_reference_value(reference_value : UInt32) : Nil
      self.send("setStencilReferenceValue:", Void, reference_value)
    ensure
      Metal.keep_alive({self, reference_value})
    end

    # -[MTL4RenderCommandEncoder setStencilFrontReferenceValue:backReferenceValue:]
    def set_stencil_front_reference_value_back_reference_value(front_reference_value : UInt32, back_reference_value : UInt32) : Nil
      self.send("setStencilFrontReferenceValue:backReferenceValue:", Void, front_reference_value, back_reference_value)
    ensure
      Metal.keep_alive({self, front_reference_value, back_reference_value})
    end

    # -[MTL4RenderCommandEncoder setVisibilityResultMode:offset:]
    def set_visibility_result_mode_offset(mode : VisibilityResultMode, offset : UInt64) : Nil
      self.send("setVisibilityResultMode:offset:", Void, mode.value, offset)
    ensure
      Metal.keep_alive({self, mode, offset})
    end

    # -[MTL4RenderCommandEncoder setColorStoreAction:atIndex:]
    def set_color_store_action_at_index(store_action : StoreAction, color_attachment_index : UInt64) : Nil
      self.send("setColorStoreAction:atIndex:", Void, store_action.value, color_attachment_index)
    ensure
      Metal.keep_alive({self, store_action, color_attachment_index})
    end

    # -[MTL4RenderCommandEncoder setDepthStoreAction:]
    def set_depth_store_action(store_action : StoreAction) : Nil
      self.send("setDepthStoreAction:", Void, store_action.value)
    ensure
      Metal.keep_alive({self, store_action})
    end

    # -[MTL4RenderCommandEncoder setStencilStoreAction:]
    def set_stencil_store_action(store_action : StoreAction) : Nil
      self.send("setStencilStoreAction:", Void, store_action.value)
    ensure
      Metal.keep_alive({self, store_action})
    end

    # -[MTL4RenderCommandEncoder drawPrimitives:vertexStart:vertexCount:]
    def draw_primitives_vertex_start_vertex_count(primitive_type : PrimitiveType, vertex_start : UInt64, vertex_count : UInt64) : Nil
      self.send("drawPrimitives:vertexStart:vertexCount:", Void, primitive_type.value, vertex_start, vertex_count)
    ensure
      Metal.keep_alive({self, primitive_type, vertex_start, vertex_count})
    end

    # -[MTL4RenderCommandEncoder drawPrimitives:vertexStart:vertexCount:instanceCount:]
    def draw_primitives_vertex_start_vertex_count_instance_count(primitive_type : PrimitiveType, vertex_start : UInt64, vertex_count : UInt64, instance_count : UInt64) : Nil
      self.send("drawPrimitives:vertexStart:vertexCount:instanceCount:", Void, primitive_type.value, vertex_start, vertex_count, instance_count)
    ensure
      Metal.keep_alive({self, primitive_type, vertex_start, vertex_count, instance_count})
    end

    # -[MTL4RenderCommandEncoder drawPrimitives:vertexStart:vertexCount:instanceCount:baseInstance:]
    def draw_primitives_vertex_start_vertex_count_instance_count_base_instance(primitive_type : PrimitiveType, vertex_start : UInt64, vertex_count : UInt64, instance_count : UInt64, base_instance : UInt64) : Nil
      self.send("drawPrimitives:vertexStart:vertexCount:instanceCount:baseInstance:", Void, primitive_type.value, vertex_start, vertex_count, instance_count, base_instance)
    ensure
      Metal.keep_alive({self, primitive_type, vertex_start, vertex_count, instance_count, base_instance})
    end

    # -[MTL4RenderCommandEncoder drawIndexedPrimitives:indexCount:indexType:indexBuffer:indexBufferLength:]
    def draw_indexed_primitives_index_count_index_type_index_buffer_index_buffer_length(primitive_type : PrimitiveType, index_count : UInt64, index_type : IndexType, index_buffer : UInt64, index_buffer_length : UInt64) : Nil
      self.send("drawIndexedPrimitives:indexCount:indexType:indexBuffer:indexBufferLength:", Void, primitive_type.value, index_count, index_type.value, index_buffer, index_buffer_length)
    ensure
      Metal.keep_alive({self, primitive_type, index_count, index_type, index_buffer, index_buffer_length})
    end

    # -[MTL4RenderCommandEncoder drawIndexedPrimitives:indexCount:indexType:indexBuffer:indexBufferLength:instanceCount:]
    def draw_indexed_primitives_index_count_index_type_index_buffer_index_buffer_length_instance_count(primitive_type : PrimitiveType, index_count : UInt64, index_type : IndexType, index_buffer : UInt64, index_buffer_length : UInt64, instance_count : UInt64) : Nil
      self.send("drawIndexedPrimitives:indexCount:indexType:indexBuffer:indexBufferLength:instanceCount:", Void, primitive_type.value, index_count, index_type.value, index_buffer, index_buffer_length, instance_count)
    ensure
      Metal.keep_alive({self, primitive_type, index_count, index_type, index_buffer, index_buffer_length, instance_count})
    end

    # -[MTL4RenderCommandEncoder drawIndexedPrimitives:indexCount:indexType:indexBuffer:indexBufferLength:instanceCount:baseVertex:baseInstance:]
    def draw_indexed_primitives_index_count_index_type_index_buffer_index_buffer_length_instance_count_base_vertex_base_instance(primitive_type : PrimitiveType, index_count : UInt64, index_type : IndexType, index_buffer : UInt64, index_buffer_length : UInt64, instance_count : UInt64, base_vertex : Int64, base_instance : UInt64) : Nil
      self.send("drawIndexedPrimitives:indexCount:indexType:indexBuffer:indexBufferLength:instanceCount:baseVertex:baseInstance:", Void, primitive_type.value, index_count, index_type.value, index_buffer, index_buffer_length, instance_count, base_vertex, base_instance)
    ensure
      Metal.keep_alive({self, primitive_type, index_count, index_type, index_buffer, index_buffer_length, instance_count, base_vertex, base_instance})
    end

    # -[MTL4RenderCommandEncoder drawPrimitives:indirectBuffer:]
    def draw_primitives_indirect_buffer(primitive_type : PrimitiveType, indirect_buffer : UInt64) : Nil
      self.send("drawPrimitives:indirectBuffer:", Void, primitive_type.value, indirect_buffer)
    ensure
      Metal.keep_alive({self, primitive_type, indirect_buffer})
    end

    # -[MTL4RenderCommandEncoder drawIndexedPrimitives:indexType:indexBuffer:indexBufferLength:indirectBuffer:]
    def draw_indexed_primitives_index_type_index_buffer_index_buffer_length_indirect_buffer(primitive_type : PrimitiveType, index_type : IndexType, index_buffer : UInt64, index_buffer_length : UInt64, indirect_buffer : UInt64) : Nil
      self.send("drawIndexedPrimitives:indexType:indexBuffer:indexBufferLength:indirectBuffer:", Void, primitive_type.value, index_type.value, index_buffer, index_buffer_length, indirect_buffer)
    ensure
      Metal.keep_alive({self, primitive_type, index_type, index_buffer, index_buffer_length, indirect_buffer})
    end

    # -[MTL4RenderCommandEncoder executeCommandsInBuffer:withRange:]
    def execute_commands_in_buffer_with_range(indirect_command_buffer : IndirectCommandBuffer, execution_range : LibMetal::Range) : Nil
      retain_encoded(indirect_command_buffer)
      self.send("executeCommandsInBuffer:withRange:", Void, indirect_command_buffer.to_unsafe, execution_range)
    ensure
      Metal.keep_alive({self, indirect_command_buffer, execution_range})
    end

    # -[MTL4RenderCommandEncoder executeCommandsInBuffer:indirectBuffer:]
    def execute_commands_in_buffer_indirect_buffer(indirect_command_buffer : IndirectCommandBuffer, indirect_range_buffer : UInt64) : Nil
      retain_encoded(indirect_command_buffer)
      self.send("executeCommandsInBuffer:indirectBuffer:", Void, indirect_command_buffer.to_unsafe, indirect_range_buffer)
    ensure
      Metal.keep_alive({self, indirect_command_buffer, indirect_range_buffer})
    end

    # -[MTL4RenderCommandEncoder setObjectThreadgroupMemoryLength:atIndex:]
    def set_object_threadgroup_memory_length_at_index(length : UInt64, index : UInt64) : Nil
      self.send("setObjectThreadgroupMemoryLength:atIndex:", Void, length, index)
    ensure
      Metal.keep_alive({self, length, index})
    end

    # -[MTL4RenderCommandEncoder drawMeshThreadgroups:threadsPerObjectThreadgroup:threadsPerMeshThreadgroup:]
    def draw_mesh_threadgroups_threads_per_object_threadgroup_threads_per_mesh_threadgroup(threadgroups_per_grid : LibMetal::Size, threads_per_object_threadgroup : LibMetal::Size, threads_per_mesh_threadgroup : LibMetal::Size) : Nil
      self.send("drawMeshThreadgroups:threadsPerObjectThreadgroup:threadsPerMeshThreadgroup:", Void, threadgroups_per_grid, threads_per_object_threadgroup, threads_per_mesh_threadgroup)
    ensure
      Metal.keep_alive({self, threadgroups_per_grid, threads_per_object_threadgroup, threads_per_mesh_threadgroup})
    end

    # -[MTL4RenderCommandEncoder drawMeshThreads:threadsPerObjectThreadgroup:threadsPerMeshThreadgroup:]
    def draw_mesh_threads_threads_per_object_threadgroup_threads_per_mesh_threadgroup(threads_per_grid : LibMetal::Size, threads_per_object_threadgroup : LibMetal::Size, threads_per_mesh_threadgroup : LibMetal::Size) : Nil
      self.send("drawMeshThreads:threadsPerObjectThreadgroup:threadsPerMeshThreadgroup:", Void, threads_per_grid, threads_per_object_threadgroup, threads_per_mesh_threadgroup)
    ensure
      Metal.keep_alive({self, threads_per_grid, threads_per_object_threadgroup, threads_per_mesh_threadgroup})
    end

    # -[MTL4RenderCommandEncoder drawMeshThreadgroupsWithIndirectBuffer:threadsPerObjectThreadgroup:threadsPerMeshThreadgroup:]
    def draw_mesh_threadgroups_with_indirect_buffer_threads_per_object_threadgroup_threads_per_mesh_threadgroup(indirect_buffer : UInt64, threads_per_object_threadgroup : LibMetal::Size, threads_per_mesh_threadgroup : LibMetal::Size) : Nil
      self.send("drawMeshThreadgroupsWithIndirectBuffer:threadsPerObjectThreadgroup:threadsPerMeshThreadgroup:", Void, indirect_buffer, threads_per_object_threadgroup, threads_per_mesh_threadgroup)
    ensure
      Metal.keep_alive({self, indirect_buffer, threads_per_object_threadgroup, threads_per_mesh_threadgroup})
    end

    # -[MTL4RenderCommandEncoder dispatchThreadsPerTile:]
    def dispatch_threads_per_tile(threads_per_tile : LibMetal::Size) : Nil
      self.send("dispatchThreadsPerTile:", Void, threads_per_tile)
    ensure
      Metal.keep_alive({self, threads_per_tile})
    end

    # -[MTL4RenderCommandEncoder setThreadgroupMemoryLength:offset:atIndex:]
    def set_threadgroup_memory_length_offset_at_index(length : UInt64, offset : UInt64, index : UInt64) : Nil
      self.send("setThreadgroupMemoryLength:offset:atIndex:", Void, length, offset, index)
    ensure
      Metal.keep_alive({self, length, offset, index})
    end

    # -[MTL4RenderCommandEncoder setArgumentTable:atStages:]
    def set_argument_table_at_stages(argument_table : Metal4ArgumentTable | Nil, stages : RenderStages) : Nil
      retain_encoded(argument_table)
      self.send("setArgumentTable:atStages:", Void, (argument_table ? argument_table.to_unsafe : Pointer(Void).null), stages.value)
    ensure
      Metal.keep_alive({self, argument_table, stages})
    end

    # -[MTL4RenderCommandEncoder setFrontFacingWinding:]
    def set_front_facing_winding(front_facing_winding : Winding) : Nil
      self.send("setFrontFacingWinding:", Void, front_facing_winding.value)
    ensure
      Metal.keep_alive({self, front_facing_winding})
    end

    # -[MTL4RenderCommandEncoder writeTimestampWithGranularity:afterStage:intoHeap:atIndex:]
    def write_timestamp_with_granularity_after_stage_into_heap_at_index(granularity : Metal4TimestampGranularity, stage : RenderStages, counter_heap : Metal4CounterHeap, index : UInt64) : Nil
      retain_encoded(counter_heap)
      self.send("writeTimestampWithGranularity:afterStage:intoHeap:atIndex:", Void, granularity.value, stage.value, counter_heap.to_unsafe, index)
    ensure
      Metal.keep_alive({self, granularity, stage, counter_heap, index})
    end

    # -[MTL4RenderCommandEncoder tileWidth]
    def tile_width : UInt64
      self.send("tileWidth", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderCommandEncoder tileHeight]
    def tile_height : UInt64
      self.send("tileHeight", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class Metal4CommandBufferOptions < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4CommandBufferOptions"), owned: true)
    end

    # -[MTL4CommandBufferOptions logState]
    def log_state : LogState | Nil
      LogState.from_native(self.send("logState", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommandBufferOptions setLogState:]
    def log_state=(log_state : LogState | Nil) : Nil
      self.send("setLogState:", Void, (log_state ? log_state.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, log_state})
    end
  end

  class Metal4CommandBuffer < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTL4CommandBuffer beginCommandBufferWithAllocator:]
    def begin_command_buffer_with_allocator(allocator : Metal4CommandAllocator) : Nil
      self.send("beginCommandBufferWithAllocator:", Void, allocator.to_unsafe)
    ensure
      Metal.keep_alive({self, allocator})
    end

    # -[MTL4CommandBuffer beginCommandBufferWithAllocator:options:]
    def begin_command_buffer_with_allocator_options(allocator : Metal4CommandAllocator, options : Metal4CommandBufferOptions) : Nil
      self.send("beginCommandBufferWithAllocator:options:", Void, allocator.to_unsafe, options.to_unsafe)
    ensure
      Metal.keep_alive({self, allocator, options})
    end

    # -[MTL4CommandBuffer endCommandBuffer]
    def end_command_buffer : Nil
      self.send("endCommandBuffer", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommandBuffer renderCommandEncoderWithDescriptor:]
    def render_command_encoder_with_descriptor(descriptor : Metal4RenderPassDescriptor) : Metal4RenderCommandEncoder | Nil
      Metal4RenderCommandEncoder.from_native(self.send("renderCommandEncoderWithDescriptor:", Pointer(Void), descriptor.to_unsafe), owned: false).tap { |encoder| encoder.try { |value| value.recording_owner = self } }
    ensure
      Metal.keep_alive({self, descriptor})
    end

    # -[MTL4CommandBuffer renderCommandEncoderWithDescriptor:options:]
    def render_command_encoder_with_descriptor_options(descriptor : Metal4RenderPassDescriptor, options : Metal4RenderEncoderOptions) : Metal4RenderCommandEncoder | Nil
      Metal4RenderCommandEncoder.from_native(self.send("renderCommandEncoderWithDescriptor:options:", Pointer(Void), descriptor.to_unsafe, options.value), owned: false).tap { |encoder| encoder.try { |value| value.recording_owner = self } }
    ensure
      Metal.keep_alive({self, descriptor, options})
    end

    # -[MTL4CommandBuffer computeCommandEncoder]
    def compute_command_encoder : Metal4ComputeCommandEncoder | Nil
      Metal4ComputeCommandEncoder.from_native(self.send("computeCommandEncoder", Pointer(Void)), owned: false).tap { |encoder| encoder.try { |value| value.recording_owner = self } }
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommandBuffer machineLearningCommandEncoder]
    def machine_learning_command_encoder : Metal4MachineLearningCommandEncoder | Nil
      Metal4MachineLearningCommandEncoder.from_native(self.send("machineLearningCommandEncoder", Pointer(Void)), owned: false).tap { |encoder| encoder.try { |value| value.recording_owner = self } }
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommandBuffer useResidencySet:]
    def use_residency_set(residency_set : ResidencySet) : Nil
      self.send("useResidencySet:", Void, residency_set.to_unsafe)
    ensure
      Metal.keep_alive({self, residency_set})
    end

    # -[MTL4CommandBuffer useResidencySets:count:]
    def use_residency_sets_count(residency_sets : ObjectPointer(ResidencySet), count : UInt64) : Nil
      self.send("useResidencySets:count:", Void, residency_sets.to_unsafe, count)
    ensure
      Metal.keep_alive({self, residency_sets, count})
    end

    # -[MTL4CommandBuffer pushDebugGroup:]
    def push_debug_group(string : String) : Nil
      self.send("pushDebugGroup:", Void, Object.string_handle(string))
    ensure
      Metal.keep_alive({self, string})
    end

    # -[MTL4CommandBuffer popDebugGroup]
    def pop_debug_group : Nil
      self.send("popDebugGroup", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommandBuffer writeTimestampIntoHeap:atIndex:]
    def write_timestamp_into_heap_at_index(counter_heap : Metal4CounterHeap, index : UInt64) : Nil
      self.send("writeTimestampIntoHeap:atIndex:", Void, counter_heap.to_unsafe, index)
    ensure
      Metal.keep_alive({self, counter_heap, index})
    end

    # -[MTL4CommandBuffer resolveCounterHeap:withRange:intoBuffer:waitFence:updateFence:]
    def resolve_counter_heap_with_range_into_buffer_wait_fence_update_fence(counter_heap : Metal4CounterHeap, range : LibMetal::Range, buffer_range : LibMetal::Metal4BufferRange, fence_to_wait : Fence | Nil, fence_to_update : Fence | Nil) : Nil
      self.send("resolveCounterHeap:withRange:intoBuffer:waitFence:updateFence:", Void, counter_heap.to_unsafe, range, buffer_range, (fence_to_wait ? fence_to_wait.to_unsafe : Pointer(Void).null), (fence_to_update ? fence_to_update.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, counter_heap, range, buffer_range, fence_to_wait, fence_to_update})
    end

    # -[MTL4CommandBuffer device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommandBuffer label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommandBuffer setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end
  end

  class Event < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLEvent device]
    def device : Device | Nil
      Device.from_native(self.send("device", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLEvent label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLEvent setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end
  end

  class SharedEventListener < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLSharedEventListener"), owned: true)
    end

    # -[MTLSharedEventListener init]
    def init : SharedEventListener
      SharedEventListener.from_native(self.send("init", Pointer(Void)), owned: true).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSharedEventListener initWithDispatchQueue:]
    def init_with_dispatch_queue(dispatch_queue : DispatchQueue) : SharedEventListener
      SharedEventListener.from_native(self.send("initWithDispatchQueue:", Pointer(Void), dispatch_queue.to_unsafe), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, dispatch_queue})
    end

    # +[MTLSharedEventListener sharedListener]
    def self.shared_listener : SharedEventListener
      SharedEventListener.from_native(Object.new(LibMetal.get_class("MTLSharedEventListener")).send("sharedListener", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLSharedEventListener dispatchQueue]
    def dispatch_queue : DispatchQueue
      DispatchQueue.from_native(self.send("dispatchQueue", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end
  end

  class SharedEvent < Event
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLSharedEvent notifyListener:atValue:block:]
    def notify_listener_at_value_block(listener : SharedEventListener, value : UInt64, block : Block12) : Nil
      self.send("notifyListener:atValue:block:", Void, listener.to_unsafe, value, block.to_unsafe)
    ensure
      Metal.keep_alive({self, listener, value, block})
    end

    # -[MTLSharedEvent newSharedEventHandle]
    def new_shared_event_handle : SharedEventHandle
      SharedEventHandle.from_native(self.send("newSharedEventHandle", Pointer(Void)), owned: true).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSharedEvent waitUntilSignaledValue:timeoutMS:]
    def wait_until_signaled_value_timeout_ms(value : UInt64, milliseconds : UInt64) : Bool
      self.send("waitUntilSignaledValue:timeoutMS:", Bool, value, milliseconds)
    ensure
      Metal.keep_alive({self, value, milliseconds})
    end

    # -[MTLSharedEvent signaledValue]
    def signaled_value : UInt64
      self.send("signaledValue", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLSharedEvent setSignaledValue:]
    def signaled_value=(signaled_value : UInt64) : Nil
      self.send("setSignaledValue:", Void, signaled_value)
    ensure
      Metal.keep_alive({self, signaled_value})
    end
  end

  class SharedEventHandle < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLSharedEventHandle"), owned: true)
    end

    # -[MTLSharedEventHandle label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end
  end

  class Metal4CommitFeedback < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTL4CommitFeedback error]
    def error : NativeError | Nil
      NativeError.from_native(self.send("error", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommitFeedback GPUStartTime]
    def gpu_start_time : Float64
      self.send("GPUStartTime", Float64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommitFeedback GPUEndTime]
    def gpu_end_time : Float64
      self.send("GPUEndTime", Float64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class Metal4CommitOptions < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4CommitOptions"), owned: true)
    end

    # -[MTL4CommitOptions addFeedbackHandler:]
    def add_feedback_handler(block : Block13) : Nil
      self.send("addFeedbackHandler:", Void, block.to_unsafe)
    ensure
      Metal.keep_alive({self, block})
    end
  end

  class Metal4CommandQueueDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4CommandQueueDescriptor"), owned: true)
    end

    # -[MTL4CommandQueueDescriptor label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommandQueueDescriptor setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTL4CommandQueueDescriptor feedbackQueue]
    def feedback_queue : DispatchQueue | Nil
      DispatchQueue.from_native(self.send("feedbackQueue", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommandQueueDescriptor setFeedbackQueue:]
    def feedback_queue=(feedback_queue : DispatchQueue | Nil) : Nil
      self.send("setFeedbackQueue:", Void, (feedback_queue ? feedback_queue.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, feedback_queue})
    end
  end

  class Metal4CommandQueue < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTL4CommandQueue commit:count:]
    def commit_count(command_buffers : ObjectPointer(Metal4CommandBuffer), count : UInt64) : Nil
      self.send("commit:count:", Void, command_buffers.to_unsafe, count)
    ensure
      Metal.keep_alive({self, command_buffers, count})
    end

    # -[MTL4CommandQueue commit:count:options:]
    def commit_count_options(command_buffers : ObjectPointer(Metal4CommandBuffer), count : UInt64, options : Metal4CommitOptions) : Nil
      self.send("commit:count:options:", Void, command_buffers.to_unsafe, count, options.to_unsafe)
    ensure
      Metal.keep_alive({self, command_buffers, count, options})
    end

    # -[MTL4CommandQueue signalEvent:value:]
    def signal_event_value(event : Event, value : UInt64) : Nil
      self.send("signalEvent:value:", Void, event.to_unsafe, value)
    ensure
      Metal.keep_alive({self, event, value})
    end

    # -[MTL4CommandQueue waitForEvent:value:]
    def wait_for_event_value(event : Event, value : UInt64) : Nil
      self.send("waitForEvent:value:", Void, event.to_unsafe, value)
    ensure
      Metal.keep_alive({self, event, value})
    end

    # -[MTL4CommandQueue signalDrawable:]
    def signal_drawable(drawable : Drawable) : Nil
      self.send("signalDrawable:", Void, drawable.to_unsafe)
    ensure
      Metal.keep_alive({self, drawable})
    end

    # -[MTL4CommandQueue waitForDrawable:]
    def wait_for_drawable(drawable : Drawable) : Nil
      self.send("waitForDrawable:", Void, drawable.to_unsafe)
    ensure
      Metal.keep_alive({self, drawable})
    end

    # -[MTL4CommandQueue addResidencySet:]
    def add_residency_set(residency_set : ResidencySet) : Nil
      self.send("addResidencySet:", Void, residency_set.to_unsafe)
    ensure
      Metal.keep_alive({self, residency_set})
    end

    # -[MTL4CommandQueue addResidencySets:count:]
    def add_residency_sets_count(residency_sets : ObjectPointer(ResidencySet), count : UInt64) : Nil
      self.send("addResidencySets:count:", Void, residency_sets.to_unsafe, count)
    ensure
      Metal.keep_alive({self, residency_sets, count})
    end

    # -[MTL4CommandQueue removeResidencySet:]
    def remove_residency_set(residency_set : ResidencySet) : Nil
      self.send("removeResidencySet:", Void, residency_set.to_unsafe)
    ensure
      Metal.keep_alive({self, residency_set})
    end

    # -[MTL4CommandQueue removeResidencySets:count:]
    def remove_residency_sets_count(residency_sets : ObjectPointer(ResidencySet), count : UInt64) : Nil
      self.send("removeResidencySets:count:", Void, residency_sets.to_unsafe, count)
    ensure
      Metal.keep_alive({self, residency_sets, count})
    end

    # -[MTL4CommandQueue updateTextureMappings:heap:operations:count:]
    def update_texture_mappings_heap_operations_count(texture : Texture, heap : Heap | Nil, operations : Pointer(LibMetal::Metal4UpdateSparseTextureMappingOperation), count : UInt64) : Nil
      self.send("updateTextureMappings:heap:operations:count:", Void, texture.to_unsafe, (heap ? heap.to_unsafe : Pointer(Void).null), operations, count)
    ensure
      Metal.keep_alive({self, texture, heap, operations, count})
    end

    # -[MTL4CommandQueue copyTextureMappingsFromTexture:toTexture:operations:count:]
    def copy_texture_mappings_from_texture_to_texture_operations_count(source_texture : Texture, destination_texture : Texture, operations : Pointer(LibMetal::Metal4CopySparseTextureMappingOperation), count : UInt64) : Nil
      self.send("copyTextureMappingsFromTexture:toTexture:operations:count:", Void, source_texture.to_unsafe, destination_texture.to_unsafe, operations, count)
    ensure
      Metal.keep_alive({self, source_texture, destination_texture, operations, count})
    end

    # -[MTL4CommandQueue updateBufferMappings:heap:operations:count:]
    def update_buffer_mappings_heap_operations_count(buffer : Buffer, heap : Heap | Nil, operations : Pointer(LibMetal::Metal4UpdateSparseBufferMappingOperation), count : UInt64) : Nil
      self.send("updateBufferMappings:heap:operations:count:", Void, buffer.to_unsafe, (heap ? heap.to_unsafe : Pointer(Void).null), operations, count)
    ensure
      Metal.keep_alive({self, buffer, heap, operations, count})
    end

    # -[MTL4CommandQueue copyBufferMappingsFromBuffer:toBuffer:operations:count:]
    def copy_buffer_mappings_from_buffer_to_buffer_operations_count(source_buffer : Buffer, destination_buffer : Buffer, operations : Pointer(LibMetal::Metal4CopySparseBufferMappingOperation), count : UInt64) : Nil
      self.send("copyBufferMappingsFromBuffer:toBuffer:operations:count:", Void, source_buffer.to_unsafe, destination_buffer.to_unsafe, operations, count)
    ensure
      Metal.keep_alive({self, source_buffer, destination_buffer, operations, count})
    end

    # -[MTL4CommandQueue device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommandQueue label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end
  end

  class CaptureDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLCaptureDescriptor"), owned: true)
    end

    # -[MTLCaptureDescriptor captureObject]
    def capture_object : Object | Nil
      Object.from_native(self.send("captureObject", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCaptureDescriptor setCaptureObject:]
    def capture_object=(capture_object : Object | Nil) : Nil
      self.send("setCaptureObject:", Void, (capture_object ? capture_object.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, capture_object})
    end

    # -[MTLCaptureDescriptor destination]
    def destination : CaptureDestination
      CaptureDestination.new(self.send("destination", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCaptureDescriptor setDestination:]
    def destination=(destination : CaptureDestination) : Nil
      self.send("setDestination:", Void, destination.value)
    ensure
      Metal.keep_alive({self, destination})
    end

    # -[MTLCaptureDescriptor outputURL]
    def output_url : URL | Nil
      URL.from_native(self.send("outputURL", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCaptureDescriptor setOutputURL:]
    def output_url=(output_url : URL | Nil) : Nil
      self.send("setOutputURL:", Void, (output_url ? output_url.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, output_url})
    end
  end

  class CaptureManager < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLCaptureManager"), owned: true)
    end

    # +[MTLCaptureManager sharedCaptureManager]
    def self.shared_capture_manager : CaptureManager
      CaptureManager.from_native(Object.new(LibMetal.get_class("MTLCaptureManager")).send("sharedCaptureManager", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLCaptureManager init]
    def init : CaptureManager
      CaptureManager.from_native(self.send("init", Pointer(Void)), owned: true).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCaptureManager newCaptureScopeWithDevice:]
    def new_capture_scope_with_device(device : Device) : CaptureScope
      CaptureScope.from_native(self.send("newCaptureScopeWithDevice:", Pointer(Void), device.to_unsafe), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, device})
    end

    # -[MTLCaptureManager newCaptureScopeWithCommandQueue:]
    def new_capture_scope_with_command_queue(command_queue : CommandQueue) : CaptureScope
      CaptureScope.from_native(self.send("newCaptureScopeWithCommandQueue:", Pointer(Void), command_queue.to_unsafe), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, command_queue})
    end

    # -[MTLCaptureManager newCaptureScopeWithMTL4CommandQueue:]
    def new_capture_scope_with_mtl4_command_queue(command_queue : Metal4CommandQueue) : CaptureScope
      CaptureScope.from_native(self.send("newCaptureScopeWithMTL4CommandQueue:", Pointer(Void), command_queue.to_unsafe), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, command_queue})
    end

    # -[MTLCaptureManager supportsDestination:]
    def supports_destination(destination : CaptureDestination) : Bool
      self.send("supportsDestination:", Bool, destination.value)
    ensure
      Metal.keep_alive({self, destination})
    end

    # -[MTLCaptureManager startCaptureWithDescriptor:error:]
    def start_capture_with_descriptor_error(descriptor : CaptureDescriptor, error : ObjectPointer(NativeError)) : Bool
      self.send("startCaptureWithDescriptor:error:", Bool, descriptor.to_unsafe, error.to_unsafe)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLCaptureManager startCaptureWithDevice:]
    def start_capture_with_device(device : Device) : Nil
      self.send("startCaptureWithDevice:", Void, device.to_unsafe)
    ensure
      Metal.keep_alive({self, device})
    end

    # -[MTLCaptureManager startCaptureWithCommandQueue:]
    def start_capture_with_command_queue(command_queue : CommandQueue) : Nil
      self.send("startCaptureWithCommandQueue:", Void, command_queue.to_unsafe)
    ensure
      Metal.keep_alive({self, command_queue})
    end

    # -[MTLCaptureManager startCaptureWithScope:]
    def start_capture_with_scope(capture_scope : CaptureScope) : Nil
      self.send("startCaptureWithScope:", Void, capture_scope.to_unsafe)
    ensure
      Metal.keep_alive({self, capture_scope})
    end

    # -[MTLCaptureManager stopCapture]
    def stop_capture : Nil
      self.send("stopCapture", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCaptureManager defaultCaptureScope]
    def default_capture_scope : CaptureScope | Nil
      CaptureScope.from_native(self.send("defaultCaptureScope", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCaptureManager setDefaultCaptureScope:]
    def default_capture_scope=(default_capture_scope : CaptureScope | Nil) : Nil
      self.send("setDefaultCaptureScope:", Void, (default_capture_scope ? default_capture_scope.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, default_capture_scope})
    end

    # -[MTLCaptureManager isCapturing]
    def is_capturing : Bool
      self.send("isCapturing", Bool)
    ensure
      Metal.keep_alive({self})
    end
  end

  class CaptureScope < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLCaptureScope beginScope]
    def begin_scope : Nil
      self.send("beginScope", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCaptureScope endScope]
    def end_scope : Nil
      self.send("endScope", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCaptureScope label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCaptureScope setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLCaptureScope device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCaptureScope commandQueue]
    def command_queue : CommandQueue | Nil
      CommandQueue.from_native(self.send("commandQueue", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLCaptureScope mtl4CommandQueue]
    def mtl4_command_queue : Metal4CommandQueue | Nil
      Metal4CommandQueue.from_native(self.send("mtl4CommandQueue", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end
  end

  class IndirectRenderCommand < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLIndirectRenderCommand setRenderPipelineState:]
    def set_render_pipeline_state(pipeline_state : RenderPipelineState) : Nil
      self.send("setRenderPipelineState:", Void, pipeline_state.to_unsafe)
    ensure
      Metal.keep_alive({self, pipeline_state})
    end

    # -[MTLIndirectRenderCommand setVertexBuffer:offset:atIndex:]
    def set_vertex_buffer_offset_at_index(buffer : Buffer, offset : UInt64, index : UInt64) : Nil
      self.send("setVertexBuffer:offset:atIndex:", Void, buffer.to_unsafe, offset, index)
    ensure
      Metal.keep_alive({self, buffer, offset, index})
    end

    # -[MTLIndirectRenderCommand setFragmentBuffer:offset:atIndex:]
    def set_fragment_buffer_offset_at_index(buffer : Buffer, offset : UInt64, index : UInt64) : Nil
      self.send("setFragmentBuffer:offset:atIndex:", Void, buffer.to_unsafe, offset, index)
    ensure
      Metal.keep_alive({self, buffer, offset, index})
    end

    # -[MTLIndirectRenderCommand setVertexBuffer:offset:attributeStride:atIndex:]
    def set_vertex_buffer_offset_attribute_stride_at_index(buffer : Buffer, offset : UInt64, stride : UInt64, index : UInt64) : Nil
      self.send("setVertexBuffer:offset:attributeStride:atIndex:", Void, buffer.to_unsafe, offset, stride, index)
    ensure
      Metal.keep_alive({self, buffer, offset, stride, index})
    end

    # -[MTLIndirectRenderCommand drawPatches:patchStart:patchCount:patchIndexBuffer:patchIndexBufferOffset:instanceCount:baseInstance:tessellationFactorBuffer:tessellationFactorBufferOffset:tessellationFactorBufferInstanceStride:]
    def draw_patches_patch_start_patch_count_patch_index_buffer_patch_index_buffer_offset_instance_count_base_instance_tessellation_factor_buffer_tessellation_factor_buffer_offset_tessellation_factor_buffer_instance_stride(number_of_patch_control_points : UInt64, patch_start : UInt64, patch_count : UInt64, patch_index_buffer : Buffer | Nil, patch_index_buffer_offset : UInt64, instance_count : UInt64, base_instance : UInt64, buffer : Buffer, offset : UInt64, instance_stride : UInt64) : Nil
      self.send("drawPatches:patchStart:patchCount:patchIndexBuffer:patchIndexBufferOffset:instanceCount:baseInstance:tessellationFactorBuffer:tessellationFactorBufferOffset:tessellationFactorBufferInstanceStride:", Void, number_of_patch_control_points, patch_start, patch_count, (patch_index_buffer ? patch_index_buffer.to_unsafe : Pointer(Void).null), patch_index_buffer_offset, instance_count, base_instance, buffer.to_unsafe, offset, instance_stride)
    ensure
      Metal.keep_alive({self, number_of_patch_control_points, patch_start, patch_count, patch_index_buffer, patch_index_buffer_offset, instance_count, base_instance, buffer, offset, instance_stride})
    end

    # -[MTLIndirectRenderCommand drawIndexedPatches:patchStart:patchCount:patchIndexBuffer:patchIndexBufferOffset:controlPointIndexBuffer:controlPointIndexBufferOffset:instanceCount:baseInstance:tessellationFactorBuffer:tessellationFactorBufferOffset:tessellationFactorBufferInstanceStride:]
    def draw_indexed_patches_patch_start_patch_count_patch_index_buffer_patch_index_buffer_offset_control_point_index_buffer_control_point_index_buffer_offset_instance_count_base_instance_tessellation_factor_buffer_tessellation_factor_buffer_offset_tessellation_factor_buffer_instance_stride(number_of_patch_control_points : UInt64, patch_start : UInt64, patch_count : UInt64, patch_index_buffer : Buffer | Nil, patch_index_buffer_offset : UInt64, control_point_index_buffer : Buffer, control_point_index_buffer_offset : UInt64, instance_count : UInt64, base_instance : UInt64, buffer : Buffer, offset : UInt64, instance_stride : UInt64) : Nil
      self.send("drawIndexedPatches:patchStart:patchCount:patchIndexBuffer:patchIndexBufferOffset:controlPointIndexBuffer:controlPointIndexBufferOffset:instanceCount:baseInstance:tessellationFactorBuffer:tessellationFactorBufferOffset:tessellationFactorBufferInstanceStride:", Void, number_of_patch_control_points, patch_start, patch_count, (patch_index_buffer ? patch_index_buffer.to_unsafe : Pointer(Void).null), patch_index_buffer_offset, control_point_index_buffer.to_unsafe, control_point_index_buffer_offset, instance_count, base_instance, buffer.to_unsafe, offset, instance_stride)
    ensure
      Metal.keep_alive({self, number_of_patch_control_points, patch_start, patch_count, patch_index_buffer, patch_index_buffer_offset, control_point_index_buffer, control_point_index_buffer_offset, instance_count, base_instance, buffer, offset, instance_stride})
    end

    # -[MTLIndirectRenderCommand drawPrimitives:vertexStart:vertexCount:instanceCount:baseInstance:]
    def draw_primitives_vertex_start_vertex_count_instance_count_base_instance(primitive_type : PrimitiveType, vertex_start : UInt64, vertex_count : UInt64, instance_count : UInt64, base_instance : UInt64) : Nil
      self.send("drawPrimitives:vertexStart:vertexCount:instanceCount:baseInstance:", Void, primitive_type.value, vertex_start, vertex_count, instance_count, base_instance)
    ensure
      Metal.keep_alive({self, primitive_type, vertex_start, vertex_count, instance_count, base_instance})
    end

    # -[MTLIndirectRenderCommand drawIndexedPrimitives:indexCount:indexType:indexBuffer:indexBufferOffset:instanceCount:baseVertex:baseInstance:]
    def draw_indexed_primitives_index_count_index_type_index_buffer_index_buffer_offset_instance_count_base_vertex_base_instance(primitive_type : PrimitiveType, index_count : UInt64, index_type : IndexType, index_buffer : Buffer, index_buffer_offset : UInt64, instance_count : UInt64, base_vertex : Int64, base_instance : UInt64) : Nil
      self.send("drawIndexedPrimitives:indexCount:indexType:indexBuffer:indexBufferOffset:instanceCount:baseVertex:baseInstance:", Void, primitive_type.value, index_count, index_type.value, index_buffer.to_unsafe, index_buffer_offset, instance_count, base_vertex, base_instance)
    ensure
      Metal.keep_alive({self, primitive_type, index_count, index_type, index_buffer, index_buffer_offset, instance_count, base_vertex, base_instance})
    end

    # -[MTLIndirectRenderCommand setObjectThreadgroupMemoryLength:atIndex:]
    def set_object_threadgroup_memory_length_at_index(length : UInt64, index : UInt64) : Nil
      self.send("setObjectThreadgroupMemoryLength:atIndex:", Void, length, index)
    ensure
      Metal.keep_alive({self, length, index})
    end

    # -[MTLIndirectRenderCommand setObjectBuffer:offset:atIndex:]
    def set_object_buffer_offset_at_index(buffer : Buffer, offset : UInt64, index : UInt64) : Nil
      self.send("setObjectBuffer:offset:atIndex:", Void, buffer.to_unsafe, offset, index)
    ensure
      Metal.keep_alive({self, buffer, offset, index})
    end

    # -[MTLIndirectRenderCommand setMeshBuffer:offset:atIndex:]
    def set_mesh_buffer_offset_at_index(buffer : Buffer, offset : UInt64, index : UInt64) : Nil
      self.send("setMeshBuffer:offset:atIndex:", Void, buffer.to_unsafe, offset, index)
    ensure
      Metal.keep_alive({self, buffer, offset, index})
    end

    # -[MTLIndirectRenderCommand drawMeshThreadgroups:threadsPerObjectThreadgroup:threadsPerMeshThreadgroup:]
    def draw_mesh_threadgroups_threads_per_object_threadgroup_threads_per_mesh_threadgroup(threadgroups_per_grid : LibMetal::Size, threads_per_object_threadgroup : LibMetal::Size, threads_per_mesh_threadgroup : LibMetal::Size) : Nil
      self.send("drawMeshThreadgroups:threadsPerObjectThreadgroup:threadsPerMeshThreadgroup:", Void, threadgroups_per_grid, threads_per_object_threadgroup, threads_per_mesh_threadgroup)
    ensure
      Metal.keep_alive({self, threadgroups_per_grid, threads_per_object_threadgroup, threads_per_mesh_threadgroup})
    end

    # -[MTLIndirectRenderCommand drawMeshThreads:threadsPerObjectThreadgroup:threadsPerMeshThreadgroup:]
    def draw_mesh_threads_threads_per_object_threadgroup_threads_per_mesh_threadgroup(threads_per_grid : LibMetal::Size, threads_per_object_threadgroup : LibMetal::Size, threads_per_mesh_threadgroup : LibMetal::Size) : Nil
      self.send("drawMeshThreads:threadsPerObjectThreadgroup:threadsPerMeshThreadgroup:", Void, threads_per_grid, threads_per_object_threadgroup, threads_per_mesh_threadgroup)
    ensure
      Metal.keep_alive({self, threads_per_grid, threads_per_object_threadgroup, threads_per_mesh_threadgroup})
    end

    # -[MTLIndirectRenderCommand setBarrier]
    def set_barrier : Nil
      self.send("setBarrier", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectRenderCommand clearBarrier]
    def clear_barrier : Nil
      self.send("clearBarrier", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectRenderCommand setDepthStencilState:]
    def set_depth_stencil_state(depth_stencil_state : DepthStencilState | Nil) : Nil
      self.send("setDepthStencilState:", Void, (depth_stencil_state ? depth_stencil_state.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, depth_stencil_state})
    end

    # -[MTLIndirectRenderCommand setDepthBias:slopeScale:clamp:]
    def set_depth_bias_slope_scale_clamp(depth_bias : Float32, slope_scale : Float32, clamp : Float32) : Nil
      self.send("setDepthBias:slopeScale:clamp:", Void, depth_bias, slope_scale, clamp)
    ensure
      Metal.keep_alive({self, depth_bias, slope_scale, clamp})
    end

    # -[MTLIndirectRenderCommand setDepthClipMode:]
    def set_depth_clip_mode(depth_clip_mode : DepthClipMode) : Nil
      self.send("setDepthClipMode:", Void, depth_clip_mode.value)
    ensure
      Metal.keep_alive({self, depth_clip_mode})
    end

    # -[MTLIndirectRenderCommand setCullMode:]
    def set_cull_mode(cull_mode : CullMode) : Nil
      self.send("setCullMode:", Void, cull_mode.value)
    ensure
      Metal.keep_alive({self, cull_mode})
    end

    # -[MTLIndirectRenderCommand setFrontFacingWinding:]
    def set_front_facing_winding(front_facing_windning : Winding) : Nil
      self.send("setFrontFacingWinding:", Void, front_facing_windning.value)
    ensure
      Metal.keep_alive({self, front_facing_windning})
    end

    # -[MTLIndirectRenderCommand setTriangleFillMode:]
    def set_triangle_fill_mode(fill_mode : TriangleFillMode) : Nil
      self.send("setTriangleFillMode:", Void, fill_mode.value)
    ensure
      Metal.keep_alive({self, fill_mode})
    end

    # -[MTLIndirectRenderCommand reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end
  end

  class IndirectComputeCommand < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLIndirectComputeCommand setComputePipelineState:]
    def set_compute_pipeline_state(pipeline_state : ComputePipelineState) : Nil
      self.send("setComputePipelineState:", Void, pipeline_state.to_unsafe)
    ensure
      Metal.keep_alive({self, pipeline_state})
    end

    # -[MTLIndirectComputeCommand setKernelBuffer:offset:atIndex:]
    def set_kernel_buffer_offset_at_index(buffer : Buffer, offset : UInt64, index : UInt64) : Nil
      self.send("setKernelBuffer:offset:atIndex:", Void, buffer.to_unsafe, offset, index)
    ensure
      Metal.keep_alive({self, buffer, offset, index})
    end

    # -[MTLIndirectComputeCommand setKernelBuffer:offset:attributeStride:atIndex:]
    def set_kernel_buffer_offset_attribute_stride_at_index(buffer : Buffer, offset : UInt64, stride : UInt64, index : UInt64) : Nil
      self.send("setKernelBuffer:offset:attributeStride:atIndex:", Void, buffer.to_unsafe, offset, stride, index)
    ensure
      Metal.keep_alive({self, buffer, offset, stride, index})
    end

    # -[MTLIndirectComputeCommand concurrentDispatchThreadgroups:threadsPerThreadgroup:]
    def concurrent_dispatch_threadgroups_threads_per_threadgroup(threadgroups_per_grid : LibMetal::Size, threads_per_threadgroup : LibMetal::Size) : Nil
      self.send("concurrentDispatchThreadgroups:threadsPerThreadgroup:", Void, threadgroups_per_grid, threads_per_threadgroup)
    ensure
      Metal.keep_alive({self, threadgroups_per_grid, threads_per_threadgroup})
    end

    # -[MTLIndirectComputeCommand concurrentDispatchThreads:threadsPerThreadgroup:]
    def concurrent_dispatch_threads_threads_per_threadgroup(threads_per_grid : LibMetal::Size, threads_per_threadgroup : LibMetal::Size) : Nil
      self.send("concurrentDispatchThreads:threadsPerThreadgroup:", Void, threads_per_grid, threads_per_threadgroup)
    ensure
      Metal.keep_alive({self, threads_per_grid, threads_per_threadgroup})
    end

    # -[MTLIndirectComputeCommand setBarrier]
    def set_barrier : Nil
      self.send("setBarrier", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectComputeCommand clearBarrier]
    def clear_barrier : Nil
      self.send("clearBarrier", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectComputeCommand setImageblockWidth:height:]
    def set_imageblock_width_height(width : UInt64, height : UInt64) : Nil
      self.send("setImageblockWidth:height:", Void, width, height)
    ensure
      Metal.keep_alive({self, width, height})
    end

    # -[MTLIndirectComputeCommand reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectComputeCommand setThreadgroupMemoryLength:atIndex:]
    def set_threadgroup_memory_length_at_index(length : UInt64, index : UInt64) : Nil
      self.send("setThreadgroupMemoryLength:atIndex:", Void, length, index)
    ensure
      Metal.keep_alive({self, length, index})
    end

    # -[MTLIndirectComputeCommand setStageInRegion:]
    def set_stage_in_region(region : LibMetal::Region) : Nil
      self.send("setStageInRegion:", Void, region)
    ensure
      Metal.keep_alive({self, region})
    end
  end

  class IndirectCommandBufferDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLIndirectCommandBufferDescriptor"), owned: true)
    end

    # -[MTLIndirectCommandBufferDescriptor commandTypes]
    def command_types : IndirectCommandType
      IndirectCommandType.new(self.send("commandTypes", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setCommandTypes:]
    def command_types=(command_types : IndirectCommandType) : Nil
      self.send("setCommandTypes:", Void, command_types.value)
    ensure
      Metal.keep_alive({self, command_types})
    end

    # -[MTLIndirectCommandBufferDescriptor inheritPipelineState]
    def inherit_pipeline_state : Bool
      self.send("inheritPipelineState", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setInheritPipelineState:]
    def inherit_pipeline_state=(inherit_pipeline_state : Bool) : Nil
      self.send("setInheritPipelineState:", Void, inherit_pipeline_state)
    ensure
      Metal.keep_alive({self, inherit_pipeline_state})
    end

    # -[MTLIndirectCommandBufferDescriptor inheritBuffers]
    def inherit_buffers : Bool
      self.send("inheritBuffers", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setInheritBuffers:]
    def inherit_buffers=(inherit_buffers : Bool) : Nil
      self.send("setInheritBuffers:", Void, inherit_buffers)
    ensure
      Metal.keep_alive({self, inherit_buffers})
    end

    # -[MTLIndirectCommandBufferDescriptor inheritDepthStencilState]
    def inherit_depth_stencil_state : Bool
      self.send("inheritDepthStencilState", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setInheritDepthStencilState:]
    def inherit_depth_stencil_state=(inherit_depth_stencil_state : Bool) : Nil
      self.send("setInheritDepthStencilState:", Void, inherit_depth_stencil_state)
    ensure
      Metal.keep_alive({self, inherit_depth_stencil_state})
    end

    # -[MTLIndirectCommandBufferDescriptor inheritDepthBias]
    def inherit_depth_bias : Bool
      self.send("inheritDepthBias", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setInheritDepthBias:]
    def inherit_depth_bias=(inherit_depth_bias : Bool) : Nil
      self.send("setInheritDepthBias:", Void, inherit_depth_bias)
    ensure
      Metal.keep_alive({self, inherit_depth_bias})
    end

    # -[MTLIndirectCommandBufferDescriptor inheritDepthClipMode]
    def inherit_depth_clip_mode : Bool
      self.send("inheritDepthClipMode", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setInheritDepthClipMode:]
    def inherit_depth_clip_mode=(inherit_depth_clip_mode : Bool) : Nil
      self.send("setInheritDepthClipMode:", Void, inherit_depth_clip_mode)
    ensure
      Metal.keep_alive({self, inherit_depth_clip_mode})
    end

    # -[MTLIndirectCommandBufferDescriptor inheritCullMode]
    def inherit_cull_mode : Bool
      self.send("inheritCullMode", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setInheritCullMode:]
    def inherit_cull_mode=(inherit_cull_mode : Bool) : Nil
      self.send("setInheritCullMode:", Void, inherit_cull_mode)
    ensure
      Metal.keep_alive({self, inherit_cull_mode})
    end

    # -[MTLIndirectCommandBufferDescriptor inheritFrontFacingWinding]
    def inherit_front_facing_winding : Bool
      self.send("inheritFrontFacingWinding", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setInheritFrontFacingWinding:]
    def inherit_front_facing_winding=(inherit_front_facing_winding : Bool) : Nil
      self.send("setInheritFrontFacingWinding:", Void, inherit_front_facing_winding)
    ensure
      Metal.keep_alive({self, inherit_front_facing_winding})
    end

    # -[MTLIndirectCommandBufferDescriptor inheritTriangleFillMode]
    def inherit_triangle_fill_mode : Bool
      self.send("inheritTriangleFillMode", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setInheritTriangleFillMode:]
    def inherit_triangle_fill_mode=(inherit_triangle_fill_mode : Bool) : Nil
      self.send("setInheritTriangleFillMode:", Void, inherit_triangle_fill_mode)
    ensure
      Metal.keep_alive({self, inherit_triangle_fill_mode})
    end

    # -[MTLIndirectCommandBufferDescriptor maxVertexBufferBindCount]
    def max_vertex_buffer_bind_count : UInt64
      self.send("maxVertexBufferBindCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setMaxVertexBufferBindCount:]
    def max_vertex_buffer_bind_count=(max_vertex_buffer_bind_count : UInt64) : Nil
      self.send("setMaxVertexBufferBindCount:", Void, max_vertex_buffer_bind_count)
    ensure
      Metal.keep_alive({self, max_vertex_buffer_bind_count})
    end

    # -[MTLIndirectCommandBufferDescriptor maxFragmentBufferBindCount]
    def max_fragment_buffer_bind_count : UInt64
      self.send("maxFragmentBufferBindCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setMaxFragmentBufferBindCount:]
    def max_fragment_buffer_bind_count=(max_fragment_buffer_bind_count : UInt64) : Nil
      self.send("setMaxFragmentBufferBindCount:", Void, max_fragment_buffer_bind_count)
    ensure
      Metal.keep_alive({self, max_fragment_buffer_bind_count})
    end

    # -[MTLIndirectCommandBufferDescriptor maxKernelBufferBindCount]
    def max_kernel_buffer_bind_count : UInt64
      self.send("maxKernelBufferBindCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setMaxKernelBufferBindCount:]
    def max_kernel_buffer_bind_count=(max_kernel_buffer_bind_count : UInt64) : Nil
      self.send("setMaxKernelBufferBindCount:", Void, max_kernel_buffer_bind_count)
    ensure
      Metal.keep_alive({self, max_kernel_buffer_bind_count})
    end

    # -[MTLIndirectCommandBufferDescriptor maxKernelThreadgroupMemoryBindCount]
    def max_kernel_threadgroup_memory_bind_count : UInt64
      self.send("maxKernelThreadgroupMemoryBindCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setMaxKernelThreadgroupMemoryBindCount:]
    def max_kernel_threadgroup_memory_bind_count=(max_kernel_threadgroup_memory_bind_count : UInt64) : Nil
      self.send("setMaxKernelThreadgroupMemoryBindCount:", Void, max_kernel_threadgroup_memory_bind_count)
    ensure
      Metal.keep_alive({self, max_kernel_threadgroup_memory_bind_count})
    end

    # -[MTLIndirectCommandBufferDescriptor maxObjectBufferBindCount]
    def max_object_buffer_bind_count : UInt64
      self.send("maxObjectBufferBindCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setMaxObjectBufferBindCount:]
    def max_object_buffer_bind_count=(max_object_buffer_bind_count : UInt64) : Nil
      self.send("setMaxObjectBufferBindCount:", Void, max_object_buffer_bind_count)
    ensure
      Metal.keep_alive({self, max_object_buffer_bind_count})
    end

    # -[MTLIndirectCommandBufferDescriptor maxMeshBufferBindCount]
    def max_mesh_buffer_bind_count : UInt64
      self.send("maxMeshBufferBindCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setMaxMeshBufferBindCount:]
    def max_mesh_buffer_bind_count=(max_mesh_buffer_bind_count : UInt64) : Nil
      self.send("setMaxMeshBufferBindCount:", Void, max_mesh_buffer_bind_count)
    ensure
      Metal.keep_alive({self, max_mesh_buffer_bind_count})
    end

    # -[MTLIndirectCommandBufferDescriptor maxObjectThreadgroupMemoryBindCount]
    def max_object_threadgroup_memory_bind_count : UInt64
      self.send("maxObjectThreadgroupMemoryBindCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setMaxObjectThreadgroupMemoryBindCount:]
    def max_object_threadgroup_memory_bind_count=(max_object_threadgroup_memory_bind_count : UInt64) : Nil
      self.send("setMaxObjectThreadgroupMemoryBindCount:", Void, max_object_threadgroup_memory_bind_count)
    ensure
      Metal.keep_alive({self, max_object_threadgroup_memory_bind_count})
    end

    # -[MTLIndirectCommandBufferDescriptor supportRayTracing]
    def support_ray_tracing : Bool
      self.send("supportRayTracing", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setSupportRayTracing:]
    def support_ray_tracing=(support_ray_tracing : Bool) : Nil
      self.send("setSupportRayTracing:", Void, support_ray_tracing)
    ensure
      Metal.keep_alive({self, support_ray_tracing})
    end

    # -[MTLIndirectCommandBufferDescriptor supportDynamicAttributeStride]
    def support_dynamic_attribute_stride : Bool
      self.send("supportDynamicAttributeStride", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setSupportDynamicAttributeStride:]
    def support_dynamic_attribute_stride=(support_dynamic_attribute_stride : Bool) : Nil
      self.send("setSupportDynamicAttributeStride:", Void, support_dynamic_attribute_stride)
    ensure
      Metal.keep_alive({self, support_dynamic_attribute_stride})
    end

    # -[MTLIndirectCommandBufferDescriptor supportColorAttachmentMapping]
    def support_color_attachment_mapping : Bool
      self.send("supportColorAttachmentMapping", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBufferDescriptor setSupportColorAttachmentMapping:]
    def support_color_attachment_mapping=(support_color_attachment_mapping : Bool) : Nil
      self.send("setSupportColorAttachmentMapping:", Void, support_color_attachment_mapping)
    ensure
      Metal.keep_alive({self, support_color_attachment_mapping})
    end
  end

  class IndirectCommandBuffer < Resource
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLIndirectCommandBuffer resetWithRange:]
    def reset_with_range(range : LibMetal::Range) : Nil
      self.send("resetWithRange:", Void, range)
    ensure
      Metal.keep_alive({self, range})
    end

    # -[MTLIndirectCommandBuffer indirectRenderCommandAtIndex:]
    def indirect_render_command_at_index(command_index : UInt64) : IndirectRenderCommand
      IndirectRenderCommand.from_native(self.send("indirectRenderCommandAtIndex:", Pointer(Void), command_index), owned: false).not_nil!
    ensure
      Metal.keep_alive({self, command_index})
    end

    # -[MTLIndirectCommandBuffer indirectComputeCommandAtIndex:]
    def indirect_compute_command_at_index(command_index : UInt64) : IndirectComputeCommand
      IndirectComputeCommand.from_native(self.send("indirectComputeCommandAtIndex:", Pointer(Void), command_index), owned: false).not_nil!
    ensure
      Metal.keep_alive({self, command_index})
    end

    # -[MTLIndirectCommandBuffer size]
    def size : UInt64
      self.send("size", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIndirectCommandBuffer gpuResourceID]
    def gpu_resource_id : LibMetal::ResourceID
      self.send("gpuResourceID", LibMetal::ResourceID)
    ensure
      Metal.keep_alive({self})
    end
  end

  class LogContainer < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end
  end

  class FunctionLogDebugLocation < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLFunctionLogDebugLocation functionName]
    def function_name : String | Nil
      Object.read_string(self.send("functionName", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionLogDebugLocation URL]
    def url : URL | Nil
      URL.from_native(self.send("URL", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionLogDebugLocation line]
    def line : UInt64
      self.send("line", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionLogDebugLocation column]
    def column : UInt64
      self.send("column", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class FunctionLog < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLFunctionLog type]
    def type_ : FunctionLogType
      FunctionLogType.new(self.send("type", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionLog encoderLabel]
    def encoder_label : String | Nil
      Object.read_string(self.send("encoderLabel", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionLog function]
    def function : Function | Nil
      Function.from_native(self.send("function", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionLog debugLocation]
    def debug_location : FunctionLogDebugLocation | Nil
      FunctionLogDebugLocation.from_native(self.send("debugLocation", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end
  end

  class AccelerationStructureCommandEncoder < CommandEncoder
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLAccelerationStructureCommandEncoder buildAccelerationStructure:descriptor:scratchBuffer:scratchBufferOffset:]
    def build_acceleration_structure_descriptor_scratch_buffer_scratch_buffer_offset(acceleration_structure : AccelerationStructure, descriptor : AccelerationStructureDescriptor, scratch_buffer : Buffer, scratch_buffer_offset : UInt64) : Nil
      retain_encoded(acceleration_structure)
      retain_encoded(descriptor)
      retain_encoded(scratch_buffer)
      self.send("buildAccelerationStructure:descriptor:scratchBuffer:scratchBufferOffset:", Void, acceleration_structure.to_unsafe, descriptor.to_unsafe, scratch_buffer.to_unsafe, scratch_buffer_offset)
    ensure
      Metal.keep_alive({self, acceleration_structure, descriptor, scratch_buffer, scratch_buffer_offset})
    end

    # -[MTLAccelerationStructureCommandEncoder refitAccelerationStructure:descriptor:destination:scratchBuffer:scratchBufferOffset:]
    def refit_acceleration_structure_descriptor_destination_scratch_buffer_scratch_buffer_offset(source_acceleration_structure : AccelerationStructure, descriptor : AccelerationStructureDescriptor, destination_acceleration_structure : AccelerationStructure | Nil, scratch_buffer : Buffer | Nil, scratch_buffer_offset : UInt64) : Nil
      retain_encoded(source_acceleration_structure)
      retain_encoded(descriptor)
      retain_encoded(destination_acceleration_structure)
      retain_encoded(scratch_buffer)
      self.send("refitAccelerationStructure:descriptor:destination:scratchBuffer:scratchBufferOffset:", Void, source_acceleration_structure.to_unsafe, descriptor.to_unsafe, (destination_acceleration_structure ? destination_acceleration_structure.to_unsafe : Pointer(Void).null), (scratch_buffer ? scratch_buffer.to_unsafe : Pointer(Void).null), scratch_buffer_offset)
    ensure
      Metal.keep_alive({self, source_acceleration_structure, descriptor, destination_acceleration_structure, scratch_buffer, scratch_buffer_offset})
    end

    # -[MTLAccelerationStructureCommandEncoder refitAccelerationStructure:descriptor:destination:scratchBuffer:scratchBufferOffset:options:]
    def refit_acceleration_structure_descriptor_destination_scratch_buffer_scratch_buffer_offset_options(source_acceleration_structure : AccelerationStructure, descriptor : AccelerationStructureDescriptor, destination_acceleration_structure : AccelerationStructure | Nil, scratch_buffer : Buffer | Nil, scratch_buffer_offset : UInt64, options : AccelerationStructureRefitOptions) : Nil
      retain_encoded(source_acceleration_structure)
      retain_encoded(descriptor)
      retain_encoded(destination_acceleration_structure)
      retain_encoded(scratch_buffer)
      self.send("refitAccelerationStructure:descriptor:destination:scratchBuffer:scratchBufferOffset:options:", Void, source_acceleration_structure.to_unsafe, descriptor.to_unsafe, (destination_acceleration_structure ? destination_acceleration_structure.to_unsafe : Pointer(Void).null), (scratch_buffer ? scratch_buffer.to_unsafe : Pointer(Void).null), scratch_buffer_offset, options.value)
    ensure
      Metal.keep_alive({self, source_acceleration_structure, descriptor, destination_acceleration_structure, scratch_buffer, scratch_buffer_offset, options})
    end

    # -[MTLAccelerationStructureCommandEncoder copyAccelerationStructure:toAccelerationStructure:]
    def copy_acceleration_structure_to_acceleration_structure(source_acceleration_structure : AccelerationStructure, destination_acceleration_structure : AccelerationStructure) : Nil
      retain_encoded(source_acceleration_structure)
      retain_encoded(destination_acceleration_structure)
      self.send("copyAccelerationStructure:toAccelerationStructure:", Void, source_acceleration_structure.to_unsafe, destination_acceleration_structure.to_unsafe)
    ensure
      Metal.keep_alive({self, source_acceleration_structure, destination_acceleration_structure})
    end

    # -[MTLAccelerationStructureCommandEncoder writeCompactedAccelerationStructureSize:toBuffer:offset:]
    def write_compacted_acceleration_structure_size_to_buffer_offset(acceleration_structure : AccelerationStructure, buffer : Buffer, offset : UInt64) : Nil
      retain_encoded(acceleration_structure)
      retain_encoded(buffer)
      self.send("writeCompactedAccelerationStructureSize:toBuffer:offset:", Void, acceleration_structure.to_unsafe, buffer.to_unsafe, offset)
    ensure
      Metal.keep_alive({self, acceleration_structure, buffer, offset})
    end

    # -[MTLAccelerationStructureCommandEncoder writeCompactedAccelerationStructureSize:toBuffer:offset:sizeDataType:]
    def write_compacted_acceleration_structure_size_to_buffer_offset_size_data_type(acceleration_structure : AccelerationStructure, buffer : Buffer, offset : UInt64, size_data_type : DataType) : Nil
      retain_encoded(acceleration_structure)
      retain_encoded(buffer)
      self.send("writeCompactedAccelerationStructureSize:toBuffer:offset:sizeDataType:", Void, acceleration_structure.to_unsafe, buffer.to_unsafe, offset, size_data_type.value)
    ensure
      Metal.keep_alive({self, acceleration_structure, buffer, offset, size_data_type})
    end

    # -[MTLAccelerationStructureCommandEncoder copyAndCompactAccelerationStructure:toAccelerationStructure:]
    def copy_and_compact_acceleration_structure_to_acceleration_structure(source_acceleration_structure : AccelerationStructure, destination_acceleration_structure : AccelerationStructure) : Nil
      retain_encoded(source_acceleration_structure)
      retain_encoded(destination_acceleration_structure)
      self.send("copyAndCompactAccelerationStructure:toAccelerationStructure:", Void, source_acceleration_structure.to_unsafe, destination_acceleration_structure.to_unsafe)
    ensure
      Metal.keep_alive({self, source_acceleration_structure, destination_acceleration_structure})
    end

    # -[MTLAccelerationStructureCommandEncoder updateFence:]
    def update_fence(fence : Fence) : Nil
      retain_encoded(fence)
      self.send("updateFence:", Void, fence.to_unsafe)
    ensure
      Metal.keep_alive({self, fence})
    end

    # -[MTLAccelerationStructureCommandEncoder waitForFence:]
    def wait_for_fence(fence : Fence) : Nil
      retain_encoded(fence)
      self.send("waitForFence:", Void, fence.to_unsafe)
    ensure
      Metal.keep_alive({self, fence})
    end

    # -[MTLAccelerationStructureCommandEncoder useResource:usage:]
    def use_resource_usage(resource : Resource, usage : ResourceUsage) : Nil
      retain_encoded(resource)
      self.send("useResource:usage:", Void, resource.to_unsafe, usage.value)
    ensure
      Metal.keep_alive({self, resource, usage})
    end

    # -[MTLAccelerationStructureCommandEncoder useResources:count:usage:]
    def use_resources_count_usage(resources : ObjectPointer(Resource), count : UInt64, usage : ResourceUsage) : Nil
      count.times { |index| retain_encoded(resources[index]) }
      self.send("useResources:count:usage:", Void, resources.to_unsafe, count, usage.value)
    ensure
      Metal.keep_alive({self, resources, count, usage})
    end

    # -[MTLAccelerationStructureCommandEncoder useHeap:]
    def use_heap(heap : Heap) : Nil
      retain_encoded(heap)
      self.send("useHeap:", Void, heap.to_unsafe)
    ensure
      Metal.keep_alive({self, heap})
    end

    # -[MTLAccelerationStructureCommandEncoder useHeaps:count:]
    def use_heaps_count(heaps : ObjectPointer(Heap), count : UInt64) : Nil
      count.times { |index| retain_encoded(heaps[index]) }
      self.send("useHeaps:count:", Void, heaps.to_unsafe, count)
    ensure
      Metal.keep_alive({self, heaps, count})
    end

    # -[MTLAccelerationStructureCommandEncoder sampleCountersInBuffer:atSampleIndex:withBarrier:]
    def sample_counters_in_buffer_at_sample_index_with_barrier(sample_buffer : CounterSampleBuffer, sample_index : UInt64, barrier : Bool) : Nil
      retain_encoded(sample_buffer)
      self.send("sampleCountersInBuffer:atSampleIndex:withBarrier:", Void, sample_buffer.to_unsafe, sample_index, barrier)
    ensure
      Metal.keep_alive({self, sample_buffer, sample_index, barrier})
    end
  end

  class AccelerationStructurePassSampleBufferAttachmentDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLAccelerationStructurePassSampleBufferAttachmentDescriptor"), owned: true)
    end

    # -[MTLAccelerationStructurePassSampleBufferAttachmentDescriptor sampleBuffer]
    def sample_buffer : CounterSampleBuffer | Nil
      CounterSampleBuffer.from_native(self.send("sampleBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructurePassSampleBufferAttachmentDescriptor setSampleBuffer:]
    def sample_buffer=(sample_buffer : CounterSampleBuffer | Nil) : Nil
      self.send("setSampleBuffer:", Void, (sample_buffer ? sample_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, sample_buffer})
    end

    # -[MTLAccelerationStructurePassSampleBufferAttachmentDescriptor startOfEncoderSampleIndex]
    def start_of_encoder_sample_index : UInt64
      self.send("startOfEncoderSampleIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructurePassSampleBufferAttachmentDescriptor setStartOfEncoderSampleIndex:]
    def start_of_encoder_sample_index=(start_of_encoder_sample_index : UInt64) : Nil
      self.send("setStartOfEncoderSampleIndex:", Void, start_of_encoder_sample_index)
    ensure
      Metal.keep_alive({self, start_of_encoder_sample_index})
    end

    # -[MTLAccelerationStructurePassSampleBufferAttachmentDescriptor endOfEncoderSampleIndex]
    def end_of_encoder_sample_index : UInt64
      self.send("endOfEncoderSampleIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLAccelerationStructurePassSampleBufferAttachmentDescriptor setEndOfEncoderSampleIndex:]
    def end_of_encoder_sample_index=(end_of_encoder_sample_index : UInt64) : Nil
      self.send("setEndOfEncoderSampleIndex:", Void, end_of_encoder_sample_index)
    ensure
      Metal.keep_alive({self, end_of_encoder_sample_index})
    end
  end

  class AccelerationStructurePassSampleBufferAttachmentDescriptorArray < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLAccelerationStructurePassSampleBufferAttachmentDescriptorArray"), owned: true)
    end

    # -[MTLAccelerationStructurePassSampleBufferAttachmentDescriptorArray objectAtIndexedSubscript:]
    def object_at_indexed_subscript(attachment_index : UInt64) : AccelerationStructurePassSampleBufferAttachmentDescriptor
      AccelerationStructurePassSampleBufferAttachmentDescriptor.from_native(self.send("objectAtIndexedSubscript:", Pointer(Void), attachment_index), owned: false).not_nil!
    ensure
      Metal.keep_alive({self, attachment_index})
    end

    # -[MTLAccelerationStructurePassSampleBufferAttachmentDescriptorArray setObject:atIndexedSubscript:]
    def set_object_at_indexed_subscript(attachment : AccelerationStructurePassSampleBufferAttachmentDescriptor | Nil, attachment_index : UInt64) : Nil
      self.send("setObject:atIndexedSubscript:", Void, (attachment ? attachment.to_unsafe : Pointer(Void).null), attachment_index)
    ensure
      Metal.keep_alive({self, attachment, attachment_index})
    end
  end

  class AccelerationStructurePassDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLAccelerationStructurePassDescriptor"), owned: true)
    end

    # +[MTLAccelerationStructurePassDescriptor accelerationStructurePassDescriptor]
    def self.acceleration_structure_pass_descriptor : AccelerationStructurePassDescriptor
      AccelerationStructurePassDescriptor.from_native(Object.new(LibMetal.get_class("MTLAccelerationStructurePassDescriptor")).send("accelerationStructurePassDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLAccelerationStructurePassDescriptor sampleBufferAttachments]
    def sample_buffer_attachments : AccelerationStructurePassSampleBufferAttachmentDescriptorArray
      AccelerationStructurePassSampleBufferAttachmentDescriptorArray.from_native(self.send("sampleBufferAttachments", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end
  end

  class RasterizationRateSampleArray < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLRasterizationRateSampleArray"), owned: true)
    end

    # -[MTLRasterizationRateSampleArray objectAtIndexedSubscript:]
    def object_at_indexed_subscript(index : UInt64) : Number
      Number.from_native(self.send("objectAtIndexedSubscript:", Pointer(Void), index), owned: false).not_nil!
    ensure
      Metal.keep_alive({self, index})
    end

    # -[MTLRasterizationRateSampleArray setObject:atIndexedSubscript:]
    def set_object_at_indexed_subscript(value : Number, index : UInt64) : Nil
      self.send("setObject:atIndexedSubscript:", Void, value.to_unsafe, index)
    ensure
      Metal.keep_alive({self, value, index})
    end
  end

  class RasterizationRateLayerDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLRasterizationRateLayerDescriptor"), owned: true)
    end

    # -[MTLRasterizationRateLayerDescriptor init]
    def init : RasterizationRateLayerDescriptor
      RasterizationRateLayerDescriptor.from_native(self.send("init", Pointer(Void)), owned: true).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRasterizationRateLayerDescriptor initWithSampleCount:]
    def init_with_sample_count(sample_count : LibMetal::Size) : RasterizationRateLayerDescriptor
      RasterizationRateLayerDescriptor.from_native(self.send("initWithSampleCount:", Pointer(Void), sample_count), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, sample_count})
    end

    # -[MTLRasterizationRateLayerDescriptor initWithSampleCount:horizontal:vertical:]
    def init_with_sample_count_horizontal_vertical(sample_count : LibMetal::Size, horizontal : Pointer(Float32), vertical : Pointer(Float32)) : RasterizationRateLayerDescriptor
      RasterizationRateLayerDescriptor.from_native(self.send("initWithSampleCount:horizontal:vertical:", Pointer(Void), sample_count, horizontal, vertical), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, sample_count, horizontal, vertical})
    end

    # -[MTLRasterizationRateLayerDescriptor sampleCount]
    def sample_count : LibMetal::Size
      self.send("sampleCount", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRasterizationRateLayerDescriptor maxSampleCount]
    def max_sample_count : LibMetal::Size
      self.send("maxSampleCount", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRasterizationRateLayerDescriptor horizontalSampleStorage]
    def horizontal_sample_storage : Pointer(Float32)
      self.send("horizontalSampleStorage", Pointer(Float32))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRasterizationRateLayerDescriptor verticalSampleStorage]
    def vertical_sample_storage : Pointer(Float32)
      self.send("verticalSampleStorage", Pointer(Float32))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRasterizationRateLayerDescriptor horizontal]
    def horizontal : RasterizationRateSampleArray
      RasterizationRateSampleArray.from_native(self.send("horizontal", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRasterizationRateLayerDescriptor vertical]
    def vertical : RasterizationRateSampleArray
      RasterizationRateSampleArray.from_native(self.send("vertical", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRasterizationRateLayerDescriptor setSampleCount:]
    def sample_count=(sample_count : LibMetal::Size) : Nil
      self.send("setSampleCount:", Void, sample_count)
    ensure
      Metal.keep_alive({self, sample_count})
    end
  end

  class RasterizationRateLayerArray < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLRasterizationRateLayerArray"), owned: true)
    end

    # -[MTLRasterizationRateLayerArray objectAtIndexedSubscript:]
    def object_at_indexed_subscript(layer_index : UInt64) : RasterizationRateLayerDescriptor | Nil
      RasterizationRateLayerDescriptor.from_native(self.send("objectAtIndexedSubscript:", Pointer(Void), layer_index), owned: false)
    ensure
      Metal.keep_alive({self, layer_index})
    end

    # -[MTLRasterizationRateLayerArray setObject:atIndexedSubscript:]
    def set_object_at_indexed_subscript(layer : RasterizationRateLayerDescriptor | Nil, layer_index : UInt64) : Nil
      self.send("setObject:atIndexedSubscript:", Void, (layer ? layer.to_unsafe : Pointer(Void).null), layer_index)
    ensure
      Metal.keep_alive({self, layer, layer_index})
    end
  end

  class RasterizationRateMapDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLRasterizationRateMapDescriptor"), owned: true)
    end

    # +[MTLRasterizationRateMapDescriptor rasterizationRateMapDescriptorWithScreenSize:]
    def self.rasterization_rate_map_descriptor_with_screen_size(screen_size : LibMetal::Size) : RasterizationRateMapDescriptor
      RasterizationRateMapDescriptor.from_native(Object.new(LibMetal.get_class("MTLRasterizationRateMapDescriptor")).send("rasterizationRateMapDescriptorWithScreenSize:", Pointer(Void), screen_size), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil, screen_size})
    end

    # +[MTLRasterizationRateMapDescriptor rasterizationRateMapDescriptorWithScreenSize:layer:]
    def self.rasterization_rate_map_descriptor_with_screen_size_layer(screen_size : LibMetal::Size, layer : RasterizationRateLayerDescriptor) : RasterizationRateMapDescriptor
      RasterizationRateMapDescriptor.from_native(Object.new(LibMetal.get_class("MTLRasterizationRateMapDescriptor")).send("rasterizationRateMapDescriptorWithScreenSize:layer:", Pointer(Void), screen_size, layer.to_unsafe), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil, screen_size, layer})
    end

    # +[MTLRasterizationRateMapDescriptor rasterizationRateMapDescriptorWithScreenSize:layerCount:layers:]
    def self.rasterization_rate_map_descriptor_with_screen_size_layer_count_layers(screen_size : LibMetal::Size, layer_count : UInt64, layers : ObjectPointer(RasterizationRateLayerDescriptor)) : RasterizationRateMapDescriptor
      RasterizationRateMapDescriptor.from_native(Object.new(LibMetal.get_class("MTLRasterizationRateMapDescriptor")).send("rasterizationRateMapDescriptorWithScreenSize:layerCount:layers:", Pointer(Void), screen_size, layer_count, layers.to_unsafe), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil, screen_size, layer_count, layers})
    end

    # -[MTLRasterizationRateMapDescriptor layerAtIndex:]
    def layer_at_index(layer_index : UInt64) : RasterizationRateLayerDescriptor | Nil
      RasterizationRateLayerDescriptor.from_native(self.send("layerAtIndex:", Pointer(Void), layer_index), owned: false)
    ensure
      Metal.keep_alive({self, layer_index})
    end

    # -[MTLRasterizationRateMapDescriptor setLayer:atIndex:]
    def set_layer_at_index(layer : RasterizationRateLayerDescriptor | Nil, layer_index : UInt64) : Nil
      self.send("setLayer:atIndex:", Void, (layer ? layer.to_unsafe : Pointer(Void).null), layer_index)
    ensure
      Metal.keep_alive({self, layer, layer_index})
    end

    # -[MTLRasterizationRateMapDescriptor layers]
    def layers : RasterizationRateLayerArray
      RasterizationRateLayerArray.from_native(self.send("layers", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRasterizationRateMapDescriptor screenSize]
    def screen_size : LibMetal::Size
      self.send("screenSize", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRasterizationRateMapDescriptor setScreenSize:]
    def screen_size=(screen_size : LibMetal::Size) : Nil
      self.send("setScreenSize:", Void, screen_size)
    ensure
      Metal.keep_alive({self, screen_size})
    end

    # -[MTLRasterizationRateMapDescriptor label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRasterizationRateMapDescriptor setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLRasterizationRateMapDescriptor layerCount]
    def layer_count : UInt64
      self.send("layerCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class RasterizationRateMap < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLRasterizationRateMap copyParameterDataToBuffer:offset:]
    def copy_parameter_data_to_buffer_offset(buffer : Buffer, offset : UInt64) : Nil
      self.send("copyParameterDataToBuffer:offset:", Void, buffer.to_unsafe, offset)
    ensure
      Metal.keep_alive({self, buffer, offset})
    end

    # -[MTLRasterizationRateMap physicalSizeForLayer:]
    def physical_size_for_layer(layer_index : UInt64) : LibMetal::Size
      self.send("physicalSizeForLayer:", LibMetal::Size, layer_index)
    ensure
      Metal.keep_alive({self, layer_index})
    end

    # -[MTLRasterizationRateMap mapScreenToPhysicalCoordinates:forLayer:]
    def map_screen_to_physical_coordinates_for_layer(screen_coordinates : LibMetal::SamplePosition, layer_index : UInt64) : LibMetal::SamplePosition
      self.send("mapScreenToPhysicalCoordinates:forLayer:", LibMetal::SamplePosition, screen_coordinates, layer_index)
    ensure
      Metal.keep_alive({self, screen_coordinates, layer_index})
    end

    # -[MTLRasterizationRateMap mapPhysicalToScreenCoordinates:forLayer:]
    def map_physical_to_screen_coordinates_for_layer(physical_coordinates : LibMetal::SamplePosition, layer_index : UInt64) : LibMetal::SamplePosition
      self.send("mapPhysicalToScreenCoordinates:forLayer:", LibMetal::SamplePosition, physical_coordinates, layer_index)
    ensure
      Metal.keep_alive({self, physical_coordinates, layer_index})
    end

    # -[MTLRasterizationRateMap device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRasterizationRateMap label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRasterizationRateMap screenSize]
    def screen_size : LibMetal::Size
      self.send("screenSize", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRasterizationRateMap physicalGranularity]
    def physical_granularity : LibMetal::Size
      self.send("physicalGranularity", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRasterizationRateMap layerCount]
    def layer_count : UInt64
      self.send("layerCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLRasterizationRateMap parameterBufferSizeAndAlign]
    def parameter_buffer_size_and_align : LibMetal::SizeAndAlign
      self.send("parameterBufferSizeAndAlign", LibMetal::SizeAndAlign)
    ensure
      Metal.keep_alive({self})
    end
  end

  class DynamicLibrary < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLDynamicLibrary serializeToURL:error:]
    def serialize_to_url_error(url : URL, error : ObjectPointer(NativeError)) : Bool
      self.send("serializeToURL:error:", Bool, url.to_unsafe, error.to_unsafe)
    ensure
      Metal.keep_alive({self, url, error})
    end

    # -[MTLDynamicLibrary label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDynamicLibrary setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLDynamicLibrary device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLDynamicLibrary installName]
    def install_name : String
      Object.read_string(self.send("installName", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end
  end

  class LogState < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLLogState addLogHandler:]
    def add_log_handler(block : Block14 | Nil) : Nil
      self.send("addLogHandler:", Void, (block ? block.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, block})
    end
  end

  class LogStateDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLLogStateDescriptor"), owned: true)
    end

    # -[MTLLogStateDescriptor level]
    def level : LogLevel
      LogLevel.new(self.send("level", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLLogStateDescriptor setLevel:]
    def level=(level : LogLevel) : Nil
      self.send("setLevel:", Void, level.value)
    ensure
      Metal.keep_alive({self, level})
    end

    # -[MTLLogStateDescriptor bufferSize]
    def buffer_size : Int64
      self.send("bufferSize", Int64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLLogStateDescriptor setBufferSize:]
    def buffer_size=(buffer_size : Int64) : Nil
      self.send("setBufferSize:", Void, buffer_size)
    ensure
      Metal.keep_alive({self, buffer_size})
    end
  end

  class BinaryArchiveDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLBinaryArchiveDescriptor"), owned: true)
    end

    # -[MTLBinaryArchiveDescriptor url]
    def url : URL | Nil
      URL.from_native(self.send("url", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBinaryArchiveDescriptor setUrl:]
    def url=(url : URL | Nil) : Nil
      self.send("setUrl:", Void, (url ? url.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, url})
    end
  end

  class BinaryArchive < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLBinaryArchive addComputePipelineFunctionsWithDescriptor:error:]
    def add_compute_pipeline_functions_with_descriptor_error(descriptor : ComputePipelineDescriptor, error : ObjectPointer(NativeError)) : Bool
      self.send("addComputePipelineFunctionsWithDescriptor:error:", Bool, descriptor.to_unsafe, error.to_unsafe)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLBinaryArchive addRenderPipelineFunctionsWithDescriptor:error:]
    def add_render_pipeline_functions_with_descriptor_error(descriptor : RenderPipelineDescriptor, error : ObjectPointer(NativeError)) : Bool
      self.send("addRenderPipelineFunctionsWithDescriptor:error:", Bool, descriptor.to_unsafe, error.to_unsafe)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLBinaryArchive addTileRenderPipelineFunctionsWithDescriptor:error:]
    def add_tile_render_pipeline_functions_with_descriptor_error(descriptor : TileRenderPipelineDescriptor, error : ObjectPointer(NativeError)) : Bool
      self.send("addTileRenderPipelineFunctionsWithDescriptor:error:", Bool, descriptor.to_unsafe, error.to_unsafe)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLBinaryArchive addMeshRenderPipelineFunctionsWithDescriptor:error:]
    def add_mesh_render_pipeline_functions_with_descriptor_error(descriptor : MeshRenderPipelineDescriptor, error : ObjectPointer(NativeError)) : Bool
      self.send("addMeshRenderPipelineFunctionsWithDescriptor:error:", Bool, descriptor.to_unsafe, error.to_unsafe)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLBinaryArchive addLibraryWithDescriptor:error:]
    def add_library_with_descriptor_error(descriptor : StitchedLibraryDescriptor, error : ObjectPointer(NativeError)) : Bool
      self.send("addLibraryWithDescriptor:error:", Bool, descriptor.to_unsafe, error.to_unsafe)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTLBinaryArchive serializeToURL:error:]
    def serialize_to_url_error(url : URL, error : ObjectPointer(NativeError)) : Bool
      self.send("serializeToURL:error:", Bool, url.to_unsafe, error.to_unsafe)
    ensure
      Metal.keep_alive({self, url, error})
    end

    # -[MTLBinaryArchive addFunctionWithDescriptor:library:error:]
    def add_function_with_descriptor_library_error(descriptor : FunctionDescriptor, library : Library, error : ObjectPointer(NativeError)) : Bool
      self.send("addFunctionWithDescriptor:library:error:", Bool, descriptor.to_unsafe, library.to_unsafe, error.to_unsafe)
    ensure
      Metal.keep_alive({self, descriptor, library, error})
    end

    # -[MTLBinaryArchive label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLBinaryArchive setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLBinaryArchive device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end
  end

  class IntersectionFunctionTableDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLIntersectionFunctionTableDescriptor"), owned: true)
    end

    # +[MTLIntersectionFunctionTableDescriptor intersectionFunctionTableDescriptor]
    def self.intersection_function_table_descriptor : IntersectionFunctionTableDescriptor
      IntersectionFunctionTableDescriptor.from_native(Object.new(LibMetal.get_class("MTLIntersectionFunctionTableDescriptor")).send("intersectionFunctionTableDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({nil})
    end

    # -[MTLIntersectionFunctionTableDescriptor functionCount]
    def function_count : UInt64
      self.send("functionCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIntersectionFunctionTableDescriptor setFunctionCount:]
    def function_count=(function_count : UInt64) : Nil
      self.send("setFunctionCount:", Void, function_count)
    ensure
      Metal.keep_alive({self, function_count})
    end
  end

  class IntersectionFunctionTable < Resource
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLIntersectionFunctionTable setBuffer:offset:atIndex:]
    def set_buffer_offset_at_index(buffer : Buffer | Nil, offset : UInt64, index : UInt64) : Nil
      self.send("setBuffer:offset:atIndex:", Void, (buffer ? buffer.to_unsafe : Pointer(Void).null), offset, index)
    ensure
      Metal.keep_alive({self, buffer, offset, index})
    end

    # -[MTLIntersectionFunctionTable setBuffers:offsets:withRange:]
    def set_buffers_offsets_with_range(buffers : ObjectPointer(Buffer), offsets : Pointer(UInt64), range : LibMetal::Range) : Nil
      self.send("setBuffers:offsets:withRange:", Void, buffers.to_unsafe, offsets, range)
    ensure
      Metal.keep_alive({self, buffers, offsets, range})
    end

    # -[MTLIntersectionFunctionTable setFunction:atIndex:]
    def set_function_at_index(function : FunctionHandle | Nil, index : UInt64) : Nil
      self.send("setFunction:atIndex:", Void, (function ? function.to_unsafe : Pointer(Void).null), index)
    ensure
      Metal.keep_alive({self, function, index})
    end

    # -[MTLIntersectionFunctionTable setFunctions:withRange:]
    def set_functions_with_range(functions : ObjectPointer(FunctionHandle), range : LibMetal::Range) : Nil
      self.send("setFunctions:withRange:", Void, functions.to_unsafe, range)
    ensure
      Metal.keep_alive({self, functions, range})
    end

    # -[MTLIntersectionFunctionTable setOpaqueTriangleIntersectionFunctionWithSignature:atIndex:]
    def set_opaque_triangle_intersection_function_with_signature_at_index(signature : IntersectionFunctionSignature, index : UInt64) : Nil
      self.send("setOpaqueTriangleIntersectionFunctionWithSignature:atIndex:", Void, signature.value, index)
    ensure
      Metal.keep_alive({self, signature, index})
    end

    # -[MTLIntersectionFunctionTable setOpaqueTriangleIntersectionFunctionWithSignature:withRange:]
    def set_opaque_triangle_intersection_function_with_signature_with_range(signature : IntersectionFunctionSignature, range : LibMetal::Range) : Nil
      self.send("setOpaqueTriangleIntersectionFunctionWithSignature:withRange:", Void, signature.value, range)
    ensure
      Metal.keep_alive({self, signature, range})
    end

    # -[MTLIntersectionFunctionTable setOpaqueCurveIntersectionFunctionWithSignature:atIndex:]
    def set_opaque_curve_intersection_function_with_signature_at_index(signature : IntersectionFunctionSignature, index : UInt64) : Nil
      self.send("setOpaqueCurveIntersectionFunctionWithSignature:atIndex:", Void, signature.value, index)
    ensure
      Metal.keep_alive({self, signature, index})
    end

    # -[MTLIntersectionFunctionTable setOpaqueCurveIntersectionFunctionWithSignature:withRange:]
    def set_opaque_curve_intersection_function_with_signature_with_range(signature : IntersectionFunctionSignature, range : LibMetal::Range) : Nil
      self.send("setOpaqueCurveIntersectionFunctionWithSignature:withRange:", Void, signature.value, range)
    ensure
      Metal.keep_alive({self, signature, range})
    end

    # -[MTLIntersectionFunctionTable setVisibleFunctionTable:atBufferIndex:]
    def set_visible_function_table_at_buffer_index(function_table : VisibleFunctionTable | Nil, buffer_index : UInt64) : Nil
      self.send("setVisibleFunctionTable:atBufferIndex:", Void, (function_table ? function_table.to_unsafe : Pointer(Void).null), buffer_index)
    ensure
      Metal.keep_alive({self, function_table, buffer_index})
    end

    # -[MTLIntersectionFunctionTable setVisibleFunctionTables:withBufferRange:]
    def set_visible_function_tables_with_buffer_range(function_tables : ObjectPointer(VisibleFunctionTable), buffer_range : LibMetal::Range) : Nil
      self.send("setVisibleFunctionTables:withBufferRange:", Void, function_tables.to_unsafe, buffer_range)
    ensure
      Metal.keep_alive({self, function_tables, buffer_range})
    end

    # -[MTLIntersectionFunctionTable gpuResourceID]
    def gpu_resource_id : LibMetal::ResourceID
      self.send("gpuResourceID", LibMetal::ResourceID)
    ensure
      Metal.keep_alive({self})
    end
  end

  class FunctionStitchingAttribute < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end
  end

  class FunctionStitchingAttributeAlwaysInline < FunctionStitchingAttribute
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLFunctionStitchingAttributeAlwaysInline"), owned: true)
    end
  end

  class FunctionStitchingNode < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end
  end

  class FunctionStitchingInputNode < FunctionStitchingNode
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLFunctionStitchingInputNode"), owned: true)
    end

    # -[MTLFunctionStitchingInputNode initWithArgumentIndex:]
    def init_with_argument_index(argument : UInt64) : FunctionStitchingInputNode
      FunctionStitchingInputNode.from_native(self.send("initWithArgumentIndex:", Pointer(Void), argument), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, argument})
    end

    # -[MTLFunctionStitchingInputNode argumentIndex]
    def argument_index : UInt64
      self.send("argumentIndex", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionStitchingInputNode setArgumentIndex:]
    def argument_index=(argument_index : UInt64) : Nil
      self.send("setArgumentIndex:", Void, argument_index)
    ensure
      Metal.keep_alive({self, argument_index})
    end
  end

  class FunctionStitchingFunctionNode < FunctionStitchingNode
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLFunctionStitchingFunctionNode"), owned: true)
    end

    # -[MTLFunctionStitchingFunctionNode initWithName:arguments:controlDependencies:]
    def init_with_name_arguments_control_dependencies(name : String, arguments : NativeArray(FunctionStitchingNode), control_dependencies : NativeArray(FunctionStitchingFunctionNode)) : FunctionStitchingFunctionNode
      FunctionStitchingFunctionNode.from_native(self.send("initWithName:arguments:controlDependencies:", Pointer(Void), Object.string_handle(name), arguments.to_unsafe, control_dependencies.to_unsafe), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, name, arguments, control_dependencies})
    end

    # -[MTLFunctionStitchingFunctionNode name]
    def name : String
      Object.read_string(self.send("name", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionStitchingFunctionNode setName:]
    def name=(name : String) : Nil
      self.send("setName:", Void, Object.string_handle(name))
    ensure
      Metal.keep_alive({self, name})
    end

    # -[MTLFunctionStitchingFunctionNode arguments]
    def arguments : NativeArray(FunctionStitchingNode)
      NativeArray(FunctionStitchingNode).from_native(self.send("arguments", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionStitchingFunctionNode setArguments:]
    def arguments=(arguments : NativeArray(FunctionStitchingNode)) : Nil
      self.send("setArguments:", Void, arguments.to_unsafe)
    ensure
      Metal.keep_alive({self, arguments})
    end

    # -[MTLFunctionStitchingFunctionNode controlDependencies]
    def control_dependencies : NativeArray(FunctionStitchingFunctionNode)
      NativeArray(FunctionStitchingFunctionNode).from_native(self.send("controlDependencies", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionStitchingFunctionNode setControlDependencies:]
    def control_dependencies=(control_dependencies : NativeArray(FunctionStitchingFunctionNode)) : Nil
      self.send("setControlDependencies:", Void, control_dependencies.to_unsafe)
    ensure
      Metal.keep_alive({self, control_dependencies})
    end
  end

  class FunctionStitchingGraph < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLFunctionStitchingGraph"), owned: true)
    end

    # -[MTLFunctionStitchingGraph initWithFunctionName:nodes:outputNode:attributes:]
    def init_with_function_name_nodes_output_node_attributes(function_name : String, nodes : NativeArray(FunctionStitchingFunctionNode), output_node : FunctionStitchingFunctionNode | Nil, attributes : NativeArray(FunctionStitchingAttribute)) : FunctionStitchingGraph
      FunctionStitchingGraph.from_native(self.send("initWithFunctionName:nodes:outputNode:attributes:", Pointer(Void), Object.string_handle(function_name), nodes.to_unsafe, (output_node ? output_node.to_unsafe : Pointer(Void).null), attributes.to_unsafe), owned: true).not_nil!
    ensure
      Metal.keep_alive({self, function_name, nodes, output_node, attributes})
    end

    # -[MTLFunctionStitchingGraph functionName]
    def function_name : String
      Object.read_string(self.send("functionName", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionStitchingGraph setFunctionName:]
    def function_name=(function_name : String) : Nil
      self.send("setFunctionName:", Void, Object.string_handle(function_name))
    ensure
      Metal.keep_alive({self, function_name})
    end

    # -[MTLFunctionStitchingGraph nodes]
    def nodes : NativeArray(FunctionStitchingFunctionNode)
      NativeArray(FunctionStitchingFunctionNode).from_native(self.send("nodes", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionStitchingGraph setNodes:]
    def nodes=(nodes : NativeArray(FunctionStitchingFunctionNode)) : Nil
      self.send("setNodes:", Void, nodes.to_unsafe)
    ensure
      Metal.keep_alive({self, nodes})
    end

    # -[MTLFunctionStitchingGraph outputNode]
    def output_node : FunctionStitchingFunctionNode | Nil
      FunctionStitchingFunctionNode.from_native(self.send("outputNode", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionStitchingGraph setOutputNode:]
    def output_node=(output_node : FunctionStitchingFunctionNode | Nil) : Nil
      self.send("setOutputNode:", Void, (output_node ? output_node.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, output_node})
    end

    # -[MTLFunctionStitchingGraph attributes]
    def attributes : NativeArray(FunctionStitchingAttribute)
      NativeArray(FunctionStitchingAttribute).from_native(self.send("attributes", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLFunctionStitchingGraph setAttributes:]
    def attributes=(attributes : NativeArray(FunctionStitchingAttribute)) : Nil
      self.send("setAttributes:", Void, attributes.to_unsafe)
    ensure
      Metal.keep_alive({self, attributes})
    end
  end

  class StitchedLibraryDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLStitchedLibraryDescriptor"), owned: true)
    end

    # -[MTLStitchedLibraryDescriptor functionGraphs]
    def function_graphs : NativeArray(FunctionStitchingGraph)
      NativeArray(FunctionStitchingGraph).from_native(self.send("functionGraphs", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStitchedLibraryDescriptor setFunctionGraphs:]
    def function_graphs=(function_graphs : NativeArray(FunctionStitchingGraph)) : Nil
      self.send("setFunctionGraphs:", Void, function_graphs.to_unsafe)
    ensure
      Metal.keep_alive({self, function_graphs})
    end

    # -[MTLStitchedLibraryDescriptor functions]
    def functions : NativeArray(Function)
      NativeArray(Function).from_native(self.send("functions", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStitchedLibraryDescriptor setFunctions:]
    def functions=(functions : NativeArray(Function)) : Nil
      self.send("setFunctions:", Void, functions.to_unsafe)
    ensure
      Metal.keep_alive({self, functions})
    end

    # -[MTLStitchedLibraryDescriptor binaryArchives]
    def binary_archives : NativeArray(BinaryArchive)
      NativeArray(BinaryArchive).from_native(self.send("binaryArchives", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStitchedLibraryDescriptor setBinaryArchives:]
    def binary_archives=(binary_archives : NativeArray(BinaryArchive)) : Nil
      self.send("setBinaryArchives:", Void, binary_archives.to_unsafe)
    ensure
      Metal.keep_alive({self, binary_archives})
    end

    # -[MTLStitchedLibraryDescriptor options]
    def options : StitchedLibraryOptions
      StitchedLibraryOptions.new(self.send("options", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLStitchedLibraryDescriptor setOptions:]
    def options=(options : StitchedLibraryOptions) : Nil
      self.send("setOptions:", Void, options.value)
    ensure
      Metal.keep_alive({self, options})
    end
  end

  class IOCommandQueue < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLIOCommandQueue enqueueBarrier]
    def enqueue_barrier : Nil
      self.send("enqueueBarrier", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIOCommandQueue commandBuffer]
    def command_buffer : IOCommandBuffer
      IOCommandBuffer.from_native(self.send("commandBuffer", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIOCommandQueue commandBufferWithUnretainedReferences]
    def command_buffer_with_unretained_references : IOCommandBuffer
      IOCommandBuffer.from_native(self.send("commandBufferWithUnretainedReferences", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIOCommandQueue label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIOCommandQueue setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end
  end

  class IOScratchBuffer < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLIOScratchBuffer buffer]
    def buffer : Buffer
      Buffer.from_native(self.send("buffer", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end
  end

  class IOScratchBufferAllocator < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLIOScratchBufferAllocator newScratchBufferWithMinimumSize:]
    def new_scratch_buffer_with_minimum_size(minimum_size : UInt64) : IOScratchBuffer | Nil
      IOScratchBuffer.from_native(self.send("newScratchBufferWithMinimumSize:", Pointer(Void), minimum_size), owned: true)
    ensure
      Metal.keep_alive({self, minimum_size})
    end
  end

  class IOCommandQueueDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLIOCommandQueueDescriptor"), owned: true)
    end

    # -[MTLIOCommandQueueDescriptor maxCommandBufferCount]
    def max_command_buffer_count : UInt64
      self.send("maxCommandBufferCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIOCommandQueueDescriptor setMaxCommandBufferCount:]
    def max_command_buffer_count=(max_command_buffer_count : UInt64) : Nil
      self.send("setMaxCommandBufferCount:", Void, max_command_buffer_count)
    ensure
      Metal.keep_alive({self, max_command_buffer_count})
    end

    # -[MTLIOCommandQueueDescriptor priority]
    def priority : IOPriority
      IOPriority.new(self.send("priority", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIOCommandQueueDescriptor setPriority:]
    def priority=(priority : IOPriority) : Nil
      self.send("setPriority:", Void, priority.value)
    ensure
      Metal.keep_alive({self, priority})
    end

    # -[MTLIOCommandQueueDescriptor type]
    def type_ : IOCommandQueueType
      IOCommandQueueType.new(self.send("type", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIOCommandQueueDescriptor setType:]
    def type=(type_ : IOCommandQueueType) : Nil
      self.send("setType:", Void, type_.value)
    ensure
      Metal.keep_alive({self, type_})
    end

    # -[MTLIOCommandQueueDescriptor maxCommandsInFlight]
    def max_commands_in_flight : UInt64
      self.send("maxCommandsInFlight", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIOCommandQueueDescriptor setMaxCommandsInFlight:]
    def max_commands_in_flight=(max_commands_in_flight : UInt64) : Nil
      self.send("setMaxCommandsInFlight:", Void, max_commands_in_flight)
    ensure
      Metal.keep_alive({self, max_commands_in_flight})
    end

    # -[MTLIOCommandQueueDescriptor scratchBufferAllocator]
    def scratch_buffer_allocator : IOScratchBufferAllocator | Nil
      IOScratchBufferAllocator.from_native(self.send("scratchBufferAllocator", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIOCommandQueueDescriptor setScratchBufferAllocator:]
    def scratch_buffer_allocator=(scratch_buffer_allocator : IOScratchBufferAllocator | Nil) : Nil
      self.send("setScratchBufferAllocator:", Void, (scratch_buffer_allocator ? scratch_buffer_allocator.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, scratch_buffer_allocator})
    end
  end

  class IOFileHandle < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLIOFileHandle label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIOFileHandle setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end
  end

  class IOCommandBuffer < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLIOCommandBuffer addCompletedHandler:]
    def add_completed_handler(block : Block15) : Nil
      self.send("addCompletedHandler:", Void, block.to_unsafe)
    ensure
      Metal.keep_alive({self, block})
    end

    # -[MTLIOCommandBuffer loadBytes:size:sourceHandle:sourceHandleOffset:]
    def load_bytes_size_source_handle_source_handle_offset(pointer : Pointer(Void), size : UInt64, source_handle : IOFileHandle, source_handle_offset : UInt64) : Nil
      self.send("loadBytes:size:sourceHandle:sourceHandleOffset:", Void, pointer, size, source_handle.to_unsafe, source_handle_offset)
    ensure
      Metal.keep_alive({self, pointer, size, source_handle, source_handle_offset})
    end

    # -[MTLIOCommandBuffer loadBuffer:offset:size:sourceHandle:sourceHandleOffset:]
    def load_buffer_offset_size_source_handle_source_handle_offset(buffer : Buffer, offset : UInt64, size : UInt64, source_handle : IOFileHandle, source_handle_offset : UInt64) : Nil
      self.send("loadBuffer:offset:size:sourceHandle:sourceHandleOffset:", Void, buffer.to_unsafe, offset, size, source_handle.to_unsafe, source_handle_offset)
    ensure
      Metal.keep_alive({self, buffer, offset, size, source_handle, source_handle_offset})
    end

    # -[MTLIOCommandBuffer loadTexture:slice:level:size:sourceBytesPerRow:sourceBytesPerImage:destinationOrigin:sourceHandle:sourceHandleOffset:]
    def load_texture_slice_level_size_source_bytes_per_row_source_bytes_per_image_destination_origin_source_handle_source_handle_offset(texture : Texture, slice : UInt64, level : UInt64, size : LibMetal::Size, source_bytes_per_row : UInt64, source_bytes_per_image : UInt64, destination_origin : LibMetal::Origin, source_handle : IOFileHandle, source_handle_offset : UInt64) : Nil
      self.send("loadTexture:slice:level:size:sourceBytesPerRow:sourceBytesPerImage:destinationOrigin:sourceHandle:sourceHandleOffset:", Void, texture.to_unsafe, slice, level, size, source_bytes_per_row, source_bytes_per_image, destination_origin, source_handle.to_unsafe, source_handle_offset)
    ensure
      Metal.keep_alive({self, texture, slice, level, size, source_bytes_per_row, source_bytes_per_image, destination_origin, source_handle, source_handle_offset})
    end

    # -[MTLIOCommandBuffer copyStatusToBuffer:offset:]
    def copy_status_to_buffer_offset(buffer : Buffer, offset : UInt64) : Nil
      self.send("copyStatusToBuffer:offset:", Void, buffer.to_unsafe, offset)
    ensure
      Metal.keep_alive({self, buffer, offset})
    end

    # -[MTLIOCommandBuffer commit]
    def commit : Nil
      self.send("commit", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIOCommandBuffer waitUntilCompleted]
    def wait_until_completed : Nil
      self.send("waitUntilCompleted", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIOCommandBuffer tryCancel]
    def try_cancel : Nil
      self.send("tryCancel", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIOCommandBuffer addBarrier]
    def add_barrier : Nil
      self.send("addBarrier", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIOCommandBuffer pushDebugGroup:]
    def push_debug_group(string : String) : Nil
      self.send("pushDebugGroup:", Void, Object.string_handle(string))
    ensure
      Metal.keep_alive({self, string})
    end

    # -[MTLIOCommandBuffer popDebugGroup]
    def pop_debug_group : Nil
      self.send("popDebugGroup", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIOCommandBuffer enqueue]
    def enqueue : Nil
      self.send("enqueue", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIOCommandBuffer waitForEvent:value:]
    def wait_for_event_value(event : SharedEvent, value : UInt64) : Nil
      self.send("waitForEvent:value:", Void, event.to_unsafe, value)
    ensure
      Metal.keep_alive({self, event, value})
    end

    # -[MTLIOCommandBuffer signalEvent:value:]
    def signal_event_value(event : SharedEvent, value : UInt64) : Nil
      self.send("signalEvent:value:", Void, event.to_unsafe, value)
    ensure
      Metal.keep_alive({self, event, value})
    end

    # -[MTLIOCommandBuffer label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIOCommandBuffer setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLIOCommandBuffer status]
    def status : IOStatus
      IOStatus.new(self.send("status", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLIOCommandBuffer error]
    def error : NativeError | Nil
      NativeError.from_native(self.send("error", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end
  end

  class ResidencySetDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLResidencySetDescriptor"), owned: true)
    end

    # -[MTLResidencySetDescriptor label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResidencySetDescriptor setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTLResidencySetDescriptor initialCapacity]
    def initial_capacity : UInt64
      self.send("initialCapacity", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResidencySetDescriptor setInitialCapacity:]
    def initial_capacity=(initial_capacity : UInt64) : Nil
      self.send("setInitialCapacity:", Void, initial_capacity)
    ensure
      Metal.keep_alive({self, initial_capacity})
    end
  end

  class ResidencySet < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLResidencySet requestResidency]
    def request_residency : Nil
      self.send("requestResidency", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResidencySet endResidency]
    def end_residency : Nil
      self.send("endResidency", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResidencySet addAllocation:]
    def add_allocation(allocation : Allocation) : Nil
      self.send("addAllocation:", Void, allocation.to_unsafe)
    ensure
      Metal.keep_alive({self, allocation})
    end

    # -[MTLResidencySet addAllocations:count:]
    def add_allocations_count(allocations : ObjectPointer(Allocation), count : UInt64) : Nil
      self.send("addAllocations:count:", Void, allocations.to_unsafe, count)
    ensure
      Metal.keep_alive({self, allocations, count})
    end

    # -[MTLResidencySet removeAllocation:]
    def remove_allocation(allocation : Allocation) : Nil
      self.send("removeAllocation:", Void, allocation.to_unsafe)
    ensure
      Metal.keep_alive({self, allocation})
    end

    # -[MTLResidencySet removeAllocations:count:]
    def remove_allocations_count(allocations : ObjectPointer(Allocation), count : UInt64) : Nil
      self.send("removeAllocations:count:", Void, allocations.to_unsafe, count)
    ensure
      Metal.keep_alive({self, allocations, count})
    end

    # -[MTLResidencySet removeAllAllocations]
    def remove_all_allocations : Nil
      self.send("removeAllAllocations", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResidencySet containsAllocation:]
    def contains_allocation(an_allocation : Allocation) : Bool
      self.send("containsAllocation:", Bool, an_allocation.to_unsafe)
    ensure
      Metal.keep_alive({self, an_allocation})
    end

    # -[MTLResidencySet commit]
    def commit : Nil
      self.send("commit", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResidencySet device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResidencySet label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResidencySet allocatedSize]
    def allocated_size : UInt64
      self.send("allocatedSize", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResidencySet allAllocations]
    def all_allocations : NativeArray(Allocation)
      NativeArray(Allocation).from_native(self.send("allAllocations", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResidencySet allocationCount]
    def allocation_count : UInt64
      self.send("allocationCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class ResourceViewPoolDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTLResourceViewPoolDescriptor"), owned: true)
    end

    # -[MTLResourceViewPoolDescriptor resourceViewCount]
    def resource_view_count : UInt64
      self.send("resourceViewCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResourceViewPoolDescriptor setResourceViewCount:]
    def resource_view_count=(resource_view_count : UInt64) : Nil
      self.send("setResourceViewCount:", Void, resource_view_count)
    ensure
      Metal.keep_alive({self, resource_view_count})
    end

    # -[MTLResourceViewPoolDescriptor label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResourceViewPoolDescriptor setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end
  end

  class ResourceViewPool < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLResourceViewPool copyResourceViewsFromPool:sourceRange:destinationIndex:]
    def copy_resource_views_from_pool_source_range_destination_index(source_pool : ResourceViewPool, source_range : LibMetal::Range, destination_index : UInt64) : LibMetal::ResourceID
      self.send("copyResourceViewsFromPool:sourceRange:destinationIndex:", LibMetal::ResourceID, source_pool.to_unsafe, source_range, destination_index)
    ensure
      Metal.keep_alive({self, source_pool, source_range, destination_index})
    end

    # -[MTLResourceViewPool baseResourceID]
    def base_resource_id : LibMetal::ResourceID
      self.send("baseResourceID", LibMetal::ResourceID)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResourceViewPool resourceViewCount]
    def resource_view_count : UInt64
      self.send("resourceViewCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResourceViewPool device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTLResourceViewPool label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end
  end

  class TextureViewPool < ResourceViewPool
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTLTextureViewPool setTextureView:atIndex:]
    def set_texture_view_at_index(texture : Texture, index : UInt64) : LibMetal::ResourceID
      self.send("setTextureView:atIndex:", LibMetal::ResourceID, texture.to_unsafe, index)
    ensure
      Metal.keep_alive({self, texture, index})
    end

    # -[MTLTextureViewPool setTextureView:descriptor:atIndex:]
    def set_texture_view_descriptor_at_index(texture : Texture, descriptor : TextureViewDescriptor, index : UInt64) : LibMetal::ResourceID
      self.send("setTextureView:descriptor:atIndex:", LibMetal::ResourceID, texture.to_unsafe, descriptor.to_unsafe, index)
    ensure
      Metal.keep_alive({self, texture, descriptor, index})
    end

    # -[MTLTextureViewPool setTextureViewFromBuffer:descriptor:offset:bytesPerRow:atIndex:]
    def set_texture_view_from_buffer_descriptor_offset_bytes_per_row_at_index(buffer : Buffer, descriptor : TextureDescriptor, offset : UInt64, bytes_per_row : UInt64, index : UInt64) : LibMetal::ResourceID
      self.send("setTextureViewFromBuffer:descriptor:offset:bytesPerRow:atIndex:", LibMetal::ResourceID, buffer.to_unsafe, descriptor.to_unsafe, offset, bytes_per_row, index)
    ensure
      Metal.keep_alive({self, buffer, descriptor, offset, bytes_per_row, index})
    end
  end

  class Metal4ArgumentTableDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4ArgumentTableDescriptor"), owned: true)
    end

    # -[MTL4ArgumentTableDescriptor maxBufferBindCount]
    def max_buffer_bind_count : UInt64
      self.send("maxBufferBindCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4ArgumentTableDescriptor setMaxBufferBindCount:]
    def max_buffer_bind_count=(max_buffer_bind_count : UInt64) : Nil
      self.send("setMaxBufferBindCount:", Void, max_buffer_bind_count)
    ensure
      Metal.keep_alive({self, max_buffer_bind_count})
    end

    # -[MTL4ArgumentTableDescriptor maxTextureBindCount]
    def max_texture_bind_count : UInt64
      self.send("maxTextureBindCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4ArgumentTableDescriptor setMaxTextureBindCount:]
    def max_texture_bind_count=(max_texture_bind_count : UInt64) : Nil
      self.send("setMaxTextureBindCount:", Void, max_texture_bind_count)
    ensure
      Metal.keep_alive({self, max_texture_bind_count})
    end

    # -[MTL4ArgumentTableDescriptor maxSamplerStateBindCount]
    def max_sampler_state_bind_count : UInt64
      self.send("maxSamplerStateBindCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4ArgumentTableDescriptor setMaxSamplerStateBindCount:]
    def max_sampler_state_bind_count=(max_sampler_state_bind_count : UInt64) : Nil
      self.send("setMaxSamplerStateBindCount:", Void, max_sampler_state_bind_count)
    ensure
      Metal.keep_alive({self, max_sampler_state_bind_count})
    end

    # -[MTL4ArgumentTableDescriptor initializeBindings]
    def initialize_bindings : Bool
      self.send("initializeBindings", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4ArgumentTableDescriptor setInitializeBindings:]
    def initialize_bindings=(initialize_bindings : Bool) : Nil
      self.send("setInitializeBindings:", Void, initialize_bindings)
    ensure
      Metal.keep_alive({self, initialize_bindings})
    end

    # -[MTL4ArgumentTableDescriptor supportAttributeStrides]
    def support_attribute_strides : Bool
      self.send("supportAttributeStrides", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4ArgumentTableDescriptor setSupportAttributeStrides:]
    def support_attribute_strides=(support_attribute_strides : Bool) : Nil
      self.send("setSupportAttributeStrides:", Void, support_attribute_strides)
    ensure
      Metal.keep_alive({self, support_attribute_strides})
    end

    # -[MTL4ArgumentTableDescriptor label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4ArgumentTableDescriptor setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end
  end

  class Metal4ArgumentTable < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTL4ArgumentTable setAddress:atIndex:]
    def set_address_at_index(gpu_address : UInt64, binding_index : UInt64) : Nil
      self.send("setAddress:atIndex:", Void, gpu_address, binding_index)
    ensure
      Metal.keep_alive({self, gpu_address, binding_index})
    end

    # -[MTL4ArgumentTable setAddress:attributeStride:atIndex:]
    def set_address_attribute_stride_at_index(gpu_address : UInt64, stride : UInt64, binding_index : UInt64) : Nil
      self.send("setAddress:attributeStride:atIndex:", Void, gpu_address, stride, binding_index)
    ensure
      Metal.keep_alive({self, gpu_address, stride, binding_index})
    end

    # -[MTL4ArgumentTable setResource:atBufferIndex:]
    def set_resource_at_buffer_index(resource_id : LibMetal::ResourceID, binding_index : UInt64) : Nil
      self.send("setResource:atBufferIndex:", Void, resource_id, binding_index)
    ensure
      Metal.keep_alive({self, resource_id, binding_index})
    end

    # -[MTL4ArgumentTable setTexture:atIndex:]
    def set_texture_at_index(resource_id : LibMetal::ResourceID, binding_index : UInt64) : Nil
      self.send("setTexture:atIndex:", Void, resource_id, binding_index)
    ensure
      Metal.keep_alive({self, resource_id, binding_index})
    end

    # -[MTL4ArgumentTable setSamplerState:atIndex:]
    def set_sampler_state_at_index(resource_id : LibMetal::ResourceID, binding_index : UInt64) : Nil
      self.send("setSamplerState:atIndex:", Void, resource_id, binding_index)
    ensure
      Metal.keep_alive({self, resource_id, binding_index})
    end

    # -[MTL4ArgumentTable device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4ArgumentTable label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end
  end

  class Metal4BinaryFunction < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTL4BinaryFunction name]
    def name : String | Nil
      Object.read_string(self.send("name", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4BinaryFunction functionType]
    def function_type : FunctionType
      FunctionType.new(self.send("functionType", UInt64))
    ensure
      Metal.keep_alive({self})
    end
  end

  class Metal4CommandAllocatorDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4CommandAllocatorDescriptor"), owned: true)
    end

    # -[MTL4CommandAllocatorDescriptor label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommandAllocatorDescriptor setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end
  end

  class Metal4CommandAllocator < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTL4CommandAllocator allocatedSize]
    def allocated_size : UInt64
      self.send("allocatedSize", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommandAllocator reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommandAllocator device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4CommandAllocator label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end
  end

  class Metal4RenderPassDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4RenderPassDescriptor"), owned: true)
    end

    # -[MTL4RenderPassDescriptor setSamplePositions:count:]
    def set_sample_positions_count(positions : Pointer(LibMetal::SamplePosition), count : UInt64) : Nil
      self.send("setSamplePositions:count:", Void, positions, count)
    ensure
      Metal.keep_alive({self, positions, count})
    end

    # -[MTL4RenderPassDescriptor getSamplePositions:count:]
    def get_sample_positions_count(positions : Pointer(LibMetal::SamplePosition), count : UInt64) : UInt64
      self.send("getSamplePositions:count:", UInt64, positions, count)
    ensure
      Metal.keep_alive({self, positions, count})
    end

    # -[MTL4RenderPassDescriptor colorAttachments]
    def color_attachments : RenderPassColorAttachmentDescriptorArray
      RenderPassColorAttachmentDescriptorArray.from_native(self.send("colorAttachments", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPassDescriptor depthAttachment]
    def depth_attachment : RenderPassDepthAttachmentDescriptor
      RenderPassDepthAttachmentDescriptor.from_native(self.send("depthAttachment", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPassDescriptor setDepthAttachment:]
    def depth_attachment=(depth_attachment : RenderPassDepthAttachmentDescriptor | Nil) : Nil
      self.send("setDepthAttachment:", Void, (depth_attachment ? depth_attachment.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, depth_attachment})
    end

    # -[MTL4RenderPassDescriptor stencilAttachment]
    def stencil_attachment : RenderPassStencilAttachmentDescriptor
      RenderPassStencilAttachmentDescriptor.from_native(self.send("stencilAttachment", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPassDescriptor setStencilAttachment:]
    def stencil_attachment=(stencil_attachment : RenderPassStencilAttachmentDescriptor | Nil) : Nil
      self.send("setStencilAttachment:", Void, (stencil_attachment ? stencil_attachment.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, stencil_attachment})
    end

    # -[MTL4RenderPassDescriptor renderTargetArrayLength]
    def render_target_array_length : UInt64
      self.send("renderTargetArrayLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPassDescriptor setRenderTargetArrayLength:]
    def render_target_array_length=(render_target_array_length : UInt64) : Nil
      self.send("setRenderTargetArrayLength:", Void, render_target_array_length)
    ensure
      Metal.keep_alive({self, render_target_array_length})
    end

    # -[MTL4RenderPassDescriptor imageblockSampleLength]
    def imageblock_sample_length : UInt64
      self.send("imageblockSampleLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPassDescriptor setImageblockSampleLength:]
    def imageblock_sample_length=(imageblock_sample_length : UInt64) : Nil
      self.send("setImageblockSampleLength:", Void, imageblock_sample_length)
    ensure
      Metal.keep_alive({self, imageblock_sample_length})
    end

    # -[MTL4RenderPassDescriptor threadgroupMemoryLength]
    def threadgroup_memory_length : UInt64
      self.send("threadgroupMemoryLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPassDescriptor setThreadgroupMemoryLength:]
    def threadgroup_memory_length=(threadgroup_memory_length : UInt64) : Nil
      self.send("setThreadgroupMemoryLength:", Void, threadgroup_memory_length)
    ensure
      Metal.keep_alive({self, threadgroup_memory_length})
    end

    # -[MTL4RenderPassDescriptor tileWidth]
    def tile_width : UInt64
      self.send("tileWidth", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPassDescriptor setTileWidth:]
    def tile_width=(tile_width : UInt64) : Nil
      self.send("setTileWidth:", Void, tile_width)
    ensure
      Metal.keep_alive({self, tile_width})
    end

    # -[MTL4RenderPassDescriptor tileHeight]
    def tile_height : UInt64
      self.send("tileHeight", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPassDescriptor setTileHeight:]
    def tile_height=(tile_height : UInt64) : Nil
      self.send("setTileHeight:", Void, tile_height)
    ensure
      Metal.keep_alive({self, tile_height})
    end

    # -[MTL4RenderPassDescriptor defaultRasterSampleCount]
    def default_raster_sample_count : UInt64
      self.send("defaultRasterSampleCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPassDescriptor setDefaultRasterSampleCount:]
    def default_raster_sample_count=(default_raster_sample_count : UInt64) : Nil
      self.send("setDefaultRasterSampleCount:", Void, default_raster_sample_count)
    ensure
      Metal.keep_alive({self, default_raster_sample_count})
    end

    # -[MTL4RenderPassDescriptor renderTargetWidth]
    def render_target_width : UInt64
      self.send("renderTargetWidth", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPassDescriptor setRenderTargetWidth:]
    def render_target_width=(render_target_width : UInt64) : Nil
      self.send("setRenderTargetWidth:", Void, render_target_width)
    ensure
      Metal.keep_alive({self, render_target_width})
    end

    # -[MTL4RenderPassDescriptor renderTargetHeight]
    def render_target_height : UInt64
      self.send("renderTargetHeight", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPassDescriptor setRenderTargetHeight:]
    def render_target_height=(render_target_height : UInt64) : Nil
      self.send("setRenderTargetHeight:", Void, render_target_height)
    ensure
      Metal.keep_alive({self, render_target_height})
    end

    # -[MTL4RenderPassDescriptor rasterizationRateMap]
    def rasterization_rate_map : RasterizationRateMap | Nil
      RasterizationRateMap.from_native(self.send("rasterizationRateMap", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPassDescriptor setRasterizationRateMap:]
    def rasterization_rate_map=(rasterization_rate_map : RasterizationRateMap | Nil) : Nil
      self.send("setRasterizationRateMap:", Void, (rasterization_rate_map ? rasterization_rate_map.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, rasterization_rate_map})
    end

    # -[MTL4RenderPassDescriptor visibilityResultBuffer]
    def visibility_result_buffer : Buffer | Nil
      Buffer.from_native(self.send("visibilityResultBuffer", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPassDescriptor setVisibilityResultBuffer:]
    def visibility_result_buffer=(visibility_result_buffer : Buffer | Nil) : Nil
      self.send("setVisibilityResultBuffer:", Void, (visibility_result_buffer ? visibility_result_buffer.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, visibility_result_buffer})
    end

    # -[MTL4RenderPassDescriptor visibilityResultType]
    def visibility_result_type : VisibilityResultType
      VisibilityResultType.new(self.send("visibilityResultType", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPassDescriptor setVisibilityResultType:]
    def visibility_result_type=(visibility_result_type : VisibilityResultType) : Nil
      self.send("setVisibilityResultType:", Void, visibility_result_type.value)
    ensure
      Metal.keep_alive({self, visibility_result_type})
    end

    # -[MTL4RenderPassDescriptor supportColorAttachmentMapping]
    def support_color_attachment_mapping : Bool
      self.send("supportColorAttachmentMapping", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPassDescriptor setSupportColorAttachmentMapping:]
    def support_color_attachment_mapping=(support_color_attachment_mapping : Bool) : Nil
      self.send("setSupportColorAttachmentMapping:", Void, support_color_attachment_mapping)
    ensure
      Metal.keep_alive({self, support_color_attachment_mapping})
    end
  end

  class Metal4AccelerationStructureDescriptor < AccelerationStructureDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4AccelerationStructureDescriptor"), owned: true)
    end
  end

  class Metal4AccelerationStructureGeometryDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4AccelerationStructureGeometryDescriptor"), owned: true)
    end

    # -[MTL4AccelerationStructureGeometryDescriptor intersectionFunctionTableOffset]
    def intersection_function_table_offset : UInt64
      self.send("intersectionFunctionTableOffset", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureGeometryDescriptor setIntersectionFunctionTableOffset:]
    def intersection_function_table_offset=(intersection_function_table_offset : UInt64) : Nil
      self.send("setIntersectionFunctionTableOffset:", Void, intersection_function_table_offset)
    ensure
      Metal.keep_alive({self, intersection_function_table_offset})
    end

    # -[MTL4AccelerationStructureGeometryDescriptor opaque]
    def opaque : Bool
      self.send("opaque", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureGeometryDescriptor setOpaque:]
    def opaque=(opaque : Bool) : Nil
      self.send("setOpaque:", Void, opaque)
    ensure
      Metal.keep_alive({self, opaque})
    end

    # -[MTL4AccelerationStructureGeometryDescriptor allowDuplicateIntersectionFunctionInvocation]
    def allow_duplicate_intersection_function_invocation : Bool
      self.send("allowDuplicateIntersectionFunctionInvocation", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureGeometryDescriptor setAllowDuplicateIntersectionFunctionInvocation:]
    def allow_duplicate_intersection_function_invocation=(allow_duplicate_intersection_function_invocation : Bool) : Nil
      self.send("setAllowDuplicateIntersectionFunctionInvocation:", Void, allow_duplicate_intersection_function_invocation)
    ensure
      Metal.keep_alive({self, allow_duplicate_intersection_function_invocation})
    end

    # -[MTL4AccelerationStructureGeometryDescriptor label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureGeometryDescriptor setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTL4AccelerationStructureGeometryDescriptor primitiveDataBuffer]
    def primitive_data_buffer : LibMetal::Metal4BufferRange
      self.send("primitiveDataBuffer", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureGeometryDescriptor setPrimitiveDataBuffer:]
    def primitive_data_buffer=(primitive_data_buffer : LibMetal::Metal4BufferRange) : Nil
      self.send("setPrimitiveDataBuffer:", Void, primitive_data_buffer)
    ensure
      Metal.keep_alive({self, primitive_data_buffer})
    end

    # -[MTL4AccelerationStructureGeometryDescriptor primitiveDataStride]
    def primitive_data_stride : UInt64
      self.send("primitiveDataStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureGeometryDescriptor setPrimitiveDataStride:]
    def primitive_data_stride=(primitive_data_stride : UInt64) : Nil
      self.send("setPrimitiveDataStride:", Void, primitive_data_stride)
    ensure
      Metal.keep_alive({self, primitive_data_stride})
    end

    # -[MTL4AccelerationStructureGeometryDescriptor primitiveDataElementSize]
    def primitive_data_element_size : UInt64
      self.send("primitiveDataElementSize", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureGeometryDescriptor setPrimitiveDataElementSize:]
    def primitive_data_element_size=(primitive_data_element_size : UInt64) : Nil
      self.send("setPrimitiveDataElementSize:", Void, primitive_data_element_size)
    ensure
      Metal.keep_alive({self, primitive_data_element_size})
    end
  end

  class Metal4PrimitiveAccelerationStructureDescriptor < Metal4AccelerationStructureDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4PrimitiveAccelerationStructureDescriptor"), owned: true)
    end

    # -[MTL4PrimitiveAccelerationStructureDescriptor geometryDescriptors]
    def geometry_descriptors : NativeArray(Metal4AccelerationStructureGeometryDescriptor) | Nil
      NativeArray(Metal4AccelerationStructureGeometryDescriptor).from_native(self.send("geometryDescriptors", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4PrimitiveAccelerationStructureDescriptor setGeometryDescriptors:]
    def geometry_descriptors=(geometry_descriptors : NativeArray(Metal4AccelerationStructureGeometryDescriptor) | Nil) : Nil
      self.send("setGeometryDescriptors:", Void, (geometry_descriptors ? geometry_descriptors.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, geometry_descriptors})
    end

    # -[MTL4PrimitiveAccelerationStructureDescriptor motionStartBorderMode]
    def motion_start_border_mode : MotionBorderMode
      MotionBorderMode.new(self.send("motionStartBorderMode", UInt32))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4PrimitiveAccelerationStructureDescriptor setMotionStartBorderMode:]
    def motion_start_border_mode=(motion_start_border_mode : MotionBorderMode) : Nil
      self.send("setMotionStartBorderMode:", Void, motion_start_border_mode.value)
    ensure
      Metal.keep_alive({self, motion_start_border_mode})
    end

    # -[MTL4PrimitiveAccelerationStructureDescriptor motionEndBorderMode]
    def motion_end_border_mode : MotionBorderMode
      MotionBorderMode.new(self.send("motionEndBorderMode", UInt32))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4PrimitiveAccelerationStructureDescriptor setMotionEndBorderMode:]
    def motion_end_border_mode=(motion_end_border_mode : MotionBorderMode) : Nil
      self.send("setMotionEndBorderMode:", Void, motion_end_border_mode.value)
    ensure
      Metal.keep_alive({self, motion_end_border_mode})
    end

    # -[MTL4PrimitiveAccelerationStructureDescriptor motionStartTime]
    def motion_start_time : Float32
      self.send("motionStartTime", Float32)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4PrimitiveAccelerationStructureDescriptor setMotionStartTime:]
    def motion_start_time=(motion_start_time : Float32) : Nil
      self.send("setMotionStartTime:", Void, motion_start_time)
    ensure
      Metal.keep_alive({self, motion_start_time})
    end

    # -[MTL4PrimitiveAccelerationStructureDescriptor motionEndTime]
    def motion_end_time : Float32
      self.send("motionEndTime", Float32)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4PrimitiveAccelerationStructureDescriptor setMotionEndTime:]
    def motion_end_time=(motion_end_time : Float32) : Nil
      self.send("setMotionEndTime:", Void, motion_end_time)
    ensure
      Metal.keep_alive({self, motion_end_time})
    end

    # -[MTL4PrimitiveAccelerationStructureDescriptor motionKeyframeCount]
    def motion_keyframe_count : UInt64
      self.send("motionKeyframeCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4PrimitiveAccelerationStructureDescriptor setMotionKeyframeCount:]
    def motion_keyframe_count=(motion_keyframe_count : UInt64) : Nil
      self.send("setMotionKeyframeCount:", Void, motion_keyframe_count)
    ensure
      Metal.keep_alive({self, motion_keyframe_count})
    end
  end

  class Metal4AccelerationStructureTriangleGeometryDescriptor < Metal4AccelerationStructureGeometryDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4AccelerationStructureTriangleGeometryDescriptor"), owned: true)
    end

    # -[MTL4AccelerationStructureTriangleGeometryDescriptor vertexBuffer]
    def vertex_buffer : LibMetal::Metal4BufferRange
      self.send("vertexBuffer", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureTriangleGeometryDescriptor setVertexBuffer:]
    def vertex_buffer=(vertex_buffer : LibMetal::Metal4BufferRange) : Nil
      self.send("setVertexBuffer:", Void, vertex_buffer)
    ensure
      Metal.keep_alive({self, vertex_buffer})
    end

    # -[MTL4AccelerationStructureTriangleGeometryDescriptor vertexFormat]
    def vertex_format : AttributeFormat
      AttributeFormat.new(self.send("vertexFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureTriangleGeometryDescriptor setVertexFormat:]
    def vertex_format=(vertex_format : AttributeFormat) : Nil
      self.send("setVertexFormat:", Void, vertex_format.value)
    ensure
      Metal.keep_alive({self, vertex_format})
    end

    # -[MTL4AccelerationStructureTriangleGeometryDescriptor vertexStride]
    def vertex_stride : UInt64
      self.send("vertexStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureTriangleGeometryDescriptor setVertexStride:]
    def vertex_stride=(vertex_stride : UInt64) : Nil
      self.send("setVertexStride:", Void, vertex_stride)
    ensure
      Metal.keep_alive({self, vertex_stride})
    end

    # -[MTL4AccelerationStructureTriangleGeometryDescriptor indexBuffer]
    def index_buffer : LibMetal::Metal4BufferRange
      self.send("indexBuffer", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureTriangleGeometryDescriptor setIndexBuffer:]
    def index_buffer=(index_buffer : LibMetal::Metal4BufferRange) : Nil
      self.send("setIndexBuffer:", Void, index_buffer)
    ensure
      Metal.keep_alive({self, index_buffer})
    end

    # -[MTL4AccelerationStructureTriangleGeometryDescriptor indexType]
    def index_type : IndexType
      IndexType.new(self.send("indexType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureTriangleGeometryDescriptor setIndexType:]
    def index_type=(index_type : IndexType) : Nil
      self.send("setIndexType:", Void, index_type.value)
    ensure
      Metal.keep_alive({self, index_type})
    end

    # -[MTL4AccelerationStructureTriangleGeometryDescriptor triangleCount]
    def triangle_count : UInt64
      self.send("triangleCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureTriangleGeometryDescriptor setTriangleCount:]
    def triangle_count=(triangle_count : UInt64) : Nil
      self.send("setTriangleCount:", Void, triangle_count)
    ensure
      Metal.keep_alive({self, triangle_count})
    end

    # -[MTL4AccelerationStructureTriangleGeometryDescriptor transformationMatrixBuffer]
    def transformation_matrix_buffer : LibMetal::Metal4BufferRange
      self.send("transformationMatrixBuffer", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureTriangleGeometryDescriptor setTransformationMatrixBuffer:]
    def transformation_matrix_buffer=(transformation_matrix_buffer : LibMetal::Metal4BufferRange) : Nil
      self.send("setTransformationMatrixBuffer:", Void, transformation_matrix_buffer)
    ensure
      Metal.keep_alive({self, transformation_matrix_buffer})
    end

    # -[MTL4AccelerationStructureTriangleGeometryDescriptor transformationMatrixLayout]
    def transformation_matrix_layout : MatrixLayout
      MatrixLayout.new(self.send("transformationMatrixLayout", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureTriangleGeometryDescriptor setTransformationMatrixLayout:]
    def transformation_matrix_layout=(transformation_matrix_layout : MatrixLayout) : Nil
      self.send("setTransformationMatrixLayout:", Void, transformation_matrix_layout.value)
    ensure
      Metal.keep_alive({self, transformation_matrix_layout})
    end
  end

  class Metal4AccelerationStructureBoundingBoxGeometryDescriptor < Metal4AccelerationStructureGeometryDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4AccelerationStructureBoundingBoxGeometryDescriptor"), owned: true)
    end

    # -[MTL4AccelerationStructureBoundingBoxGeometryDescriptor boundingBoxBuffer]
    def bounding_box_buffer : LibMetal::Metal4BufferRange
      self.send("boundingBoxBuffer", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureBoundingBoxGeometryDescriptor setBoundingBoxBuffer:]
    def bounding_box_buffer=(bounding_box_buffer : LibMetal::Metal4BufferRange) : Nil
      self.send("setBoundingBoxBuffer:", Void, bounding_box_buffer)
    ensure
      Metal.keep_alive({self, bounding_box_buffer})
    end

    # -[MTL4AccelerationStructureBoundingBoxGeometryDescriptor boundingBoxStride]
    def bounding_box_stride : UInt64
      self.send("boundingBoxStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureBoundingBoxGeometryDescriptor setBoundingBoxStride:]
    def bounding_box_stride=(bounding_box_stride : UInt64) : Nil
      self.send("setBoundingBoxStride:", Void, bounding_box_stride)
    ensure
      Metal.keep_alive({self, bounding_box_stride})
    end

    # -[MTL4AccelerationStructureBoundingBoxGeometryDescriptor boundingBoxCount]
    def bounding_box_count : UInt64
      self.send("boundingBoxCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureBoundingBoxGeometryDescriptor setBoundingBoxCount:]
    def bounding_box_count=(bounding_box_count : UInt64) : Nil
      self.send("setBoundingBoxCount:", Void, bounding_box_count)
    ensure
      Metal.keep_alive({self, bounding_box_count})
    end
  end

  class Metal4AccelerationStructureMotionTriangleGeometryDescriptor < Metal4AccelerationStructureGeometryDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4AccelerationStructureMotionTriangleGeometryDescriptor"), owned: true)
    end

    # -[MTL4AccelerationStructureMotionTriangleGeometryDescriptor vertexBuffers]
    def vertex_buffers : LibMetal::Metal4BufferRange
      self.send("vertexBuffers", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionTriangleGeometryDescriptor setVertexBuffers:]
    def vertex_buffers=(vertex_buffers : LibMetal::Metal4BufferRange) : Nil
      self.send("setVertexBuffers:", Void, vertex_buffers)
    ensure
      Metal.keep_alive({self, vertex_buffers})
    end

    # -[MTL4AccelerationStructureMotionTriangleGeometryDescriptor vertexFormat]
    def vertex_format : AttributeFormat
      AttributeFormat.new(self.send("vertexFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionTriangleGeometryDescriptor setVertexFormat:]
    def vertex_format=(vertex_format : AttributeFormat) : Nil
      self.send("setVertexFormat:", Void, vertex_format.value)
    ensure
      Metal.keep_alive({self, vertex_format})
    end

    # -[MTL4AccelerationStructureMotionTriangleGeometryDescriptor vertexStride]
    def vertex_stride : UInt64
      self.send("vertexStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionTriangleGeometryDescriptor setVertexStride:]
    def vertex_stride=(vertex_stride : UInt64) : Nil
      self.send("setVertexStride:", Void, vertex_stride)
    ensure
      Metal.keep_alive({self, vertex_stride})
    end

    # -[MTL4AccelerationStructureMotionTriangleGeometryDescriptor indexBuffer]
    def index_buffer : LibMetal::Metal4BufferRange
      self.send("indexBuffer", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionTriangleGeometryDescriptor setIndexBuffer:]
    def index_buffer=(index_buffer : LibMetal::Metal4BufferRange) : Nil
      self.send("setIndexBuffer:", Void, index_buffer)
    ensure
      Metal.keep_alive({self, index_buffer})
    end

    # -[MTL4AccelerationStructureMotionTriangleGeometryDescriptor indexType]
    def index_type : IndexType
      IndexType.new(self.send("indexType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionTriangleGeometryDescriptor setIndexType:]
    def index_type=(index_type : IndexType) : Nil
      self.send("setIndexType:", Void, index_type.value)
    ensure
      Metal.keep_alive({self, index_type})
    end

    # -[MTL4AccelerationStructureMotionTriangleGeometryDescriptor triangleCount]
    def triangle_count : UInt64
      self.send("triangleCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionTriangleGeometryDescriptor setTriangleCount:]
    def triangle_count=(triangle_count : UInt64) : Nil
      self.send("setTriangleCount:", Void, triangle_count)
    ensure
      Metal.keep_alive({self, triangle_count})
    end

    # -[MTL4AccelerationStructureMotionTriangleGeometryDescriptor transformationMatrixBuffer]
    def transformation_matrix_buffer : LibMetal::Metal4BufferRange
      self.send("transformationMatrixBuffer", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionTriangleGeometryDescriptor setTransformationMatrixBuffer:]
    def transformation_matrix_buffer=(transformation_matrix_buffer : LibMetal::Metal4BufferRange) : Nil
      self.send("setTransformationMatrixBuffer:", Void, transformation_matrix_buffer)
    ensure
      Metal.keep_alive({self, transformation_matrix_buffer})
    end

    # -[MTL4AccelerationStructureMotionTriangleGeometryDescriptor transformationMatrixLayout]
    def transformation_matrix_layout : MatrixLayout
      MatrixLayout.new(self.send("transformationMatrixLayout", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionTriangleGeometryDescriptor setTransformationMatrixLayout:]
    def transformation_matrix_layout=(transformation_matrix_layout : MatrixLayout) : Nil
      self.send("setTransformationMatrixLayout:", Void, transformation_matrix_layout.value)
    ensure
      Metal.keep_alive({self, transformation_matrix_layout})
    end
  end

  class Metal4AccelerationStructureMotionBoundingBoxGeometryDescriptor < Metal4AccelerationStructureGeometryDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4AccelerationStructureMotionBoundingBoxGeometryDescriptor"), owned: true)
    end

    # -[MTL4AccelerationStructureMotionBoundingBoxGeometryDescriptor boundingBoxBuffers]
    def bounding_box_buffers : LibMetal::Metal4BufferRange
      self.send("boundingBoxBuffers", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionBoundingBoxGeometryDescriptor setBoundingBoxBuffers:]
    def bounding_box_buffers=(bounding_box_buffers : LibMetal::Metal4BufferRange) : Nil
      self.send("setBoundingBoxBuffers:", Void, bounding_box_buffers)
    ensure
      Metal.keep_alive({self, bounding_box_buffers})
    end

    # -[MTL4AccelerationStructureMotionBoundingBoxGeometryDescriptor boundingBoxStride]
    def bounding_box_stride : UInt64
      self.send("boundingBoxStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionBoundingBoxGeometryDescriptor setBoundingBoxStride:]
    def bounding_box_stride=(bounding_box_stride : UInt64) : Nil
      self.send("setBoundingBoxStride:", Void, bounding_box_stride)
    ensure
      Metal.keep_alive({self, bounding_box_stride})
    end

    # -[MTL4AccelerationStructureMotionBoundingBoxGeometryDescriptor boundingBoxCount]
    def bounding_box_count : UInt64
      self.send("boundingBoxCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionBoundingBoxGeometryDescriptor setBoundingBoxCount:]
    def bounding_box_count=(bounding_box_count : UInt64) : Nil
      self.send("setBoundingBoxCount:", Void, bounding_box_count)
    ensure
      Metal.keep_alive({self, bounding_box_count})
    end
  end

  class Metal4AccelerationStructureCurveGeometryDescriptor < Metal4AccelerationStructureGeometryDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4AccelerationStructureCurveGeometryDescriptor"), owned: true)
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor controlPointBuffer]
    def control_point_buffer : LibMetal::Metal4BufferRange
      self.send("controlPointBuffer", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor setControlPointBuffer:]
    def control_point_buffer=(control_point_buffer : LibMetal::Metal4BufferRange) : Nil
      self.send("setControlPointBuffer:", Void, control_point_buffer)
    ensure
      Metal.keep_alive({self, control_point_buffer})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor controlPointCount]
    def control_point_count : UInt64
      self.send("controlPointCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor setControlPointCount:]
    def control_point_count=(control_point_count : UInt64) : Nil
      self.send("setControlPointCount:", Void, control_point_count)
    ensure
      Metal.keep_alive({self, control_point_count})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor controlPointStride]
    def control_point_stride : UInt64
      self.send("controlPointStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor setControlPointStride:]
    def control_point_stride=(control_point_stride : UInt64) : Nil
      self.send("setControlPointStride:", Void, control_point_stride)
    ensure
      Metal.keep_alive({self, control_point_stride})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor controlPointFormat]
    def control_point_format : AttributeFormat
      AttributeFormat.new(self.send("controlPointFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor setControlPointFormat:]
    def control_point_format=(control_point_format : AttributeFormat) : Nil
      self.send("setControlPointFormat:", Void, control_point_format.value)
    ensure
      Metal.keep_alive({self, control_point_format})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor radiusBuffer]
    def radius_buffer : LibMetal::Metal4BufferRange
      self.send("radiusBuffer", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor setRadiusBuffer:]
    def radius_buffer=(radius_buffer : LibMetal::Metal4BufferRange) : Nil
      self.send("setRadiusBuffer:", Void, radius_buffer)
    ensure
      Metal.keep_alive({self, radius_buffer})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor radiusFormat]
    def radius_format : AttributeFormat
      AttributeFormat.new(self.send("radiusFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor setRadiusFormat:]
    def radius_format=(radius_format : AttributeFormat) : Nil
      self.send("setRadiusFormat:", Void, radius_format.value)
    ensure
      Metal.keep_alive({self, radius_format})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor radiusStride]
    def radius_stride : UInt64
      self.send("radiusStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor setRadiusStride:]
    def radius_stride=(radius_stride : UInt64) : Nil
      self.send("setRadiusStride:", Void, radius_stride)
    ensure
      Metal.keep_alive({self, radius_stride})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor indexBuffer]
    def index_buffer : LibMetal::Metal4BufferRange
      self.send("indexBuffer", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor setIndexBuffer:]
    def index_buffer=(index_buffer : LibMetal::Metal4BufferRange) : Nil
      self.send("setIndexBuffer:", Void, index_buffer)
    ensure
      Metal.keep_alive({self, index_buffer})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor indexType]
    def index_type : IndexType
      IndexType.new(self.send("indexType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor setIndexType:]
    def index_type=(index_type : IndexType) : Nil
      self.send("setIndexType:", Void, index_type.value)
    ensure
      Metal.keep_alive({self, index_type})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor segmentCount]
    def segment_count : UInt64
      self.send("segmentCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor setSegmentCount:]
    def segment_count=(segment_count : UInt64) : Nil
      self.send("setSegmentCount:", Void, segment_count)
    ensure
      Metal.keep_alive({self, segment_count})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor segmentControlPointCount]
    def segment_control_point_count : UInt64
      self.send("segmentControlPointCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor setSegmentControlPointCount:]
    def segment_control_point_count=(segment_control_point_count : UInt64) : Nil
      self.send("setSegmentControlPointCount:", Void, segment_control_point_count)
    ensure
      Metal.keep_alive({self, segment_control_point_count})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor curveType]
    def curve_type : CurveType
      CurveType.new(self.send("curveType", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor setCurveType:]
    def curve_type=(curve_type : CurveType) : Nil
      self.send("setCurveType:", Void, curve_type.value)
    ensure
      Metal.keep_alive({self, curve_type})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor curveBasis]
    def curve_basis : CurveBasis
      CurveBasis.new(self.send("curveBasis", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor setCurveBasis:]
    def curve_basis=(curve_basis : CurveBasis) : Nil
      self.send("setCurveBasis:", Void, curve_basis.value)
    ensure
      Metal.keep_alive({self, curve_basis})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor curveEndCaps]
    def curve_end_caps : CurveEndCaps
      CurveEndCaps.new(self.send("curveEndCaps", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureCurveGeometryDescriptor setCurveEndCaps:]
    def curve_end_caps=(curve_end_caps : CurveEndCaps) : Nil
      self.send("setCurveEndCaps:", Void, curve_end_caps.value)
    ensure
      Metal.keep_alive({self, curve_end_caps})
    end
  end

  class Metal4AccelerationStructureMotionCurveGeometryDescriptor < Metal4AccelerationStructureGeometryDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4AccelerationStructureMotionCurveGeometryDescriptor"), owned: true)
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor controlPointBuffers]
    def control_point_buffers : LibMetal::Metal4BufferRange
      self.send("controlPointBuffers", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor setControlPointBuffers:]
    def control_point_buffers=(control_point_buffers : LibMetal::Metal4BufferRange) : Nil
      self.send("setControlPointBuffers:", Void, control_point_buffers)
    ensure
      Metal.keep_alive({self, control_point_buffers})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor controlPointCount]
    def control_point_count : UInt64
      self.send("controlPointCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor setControlPointCount:]
    def control_point_count=(control_point_count : UInt64) : Nil
      self.send("setControlPointCount:", Void, control_point_count)
    ensure
      Metal.keep_alive({self, control_point_count})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor controlPointStride]
    def control_point_stride : UInt64
      self.send("controlPointStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor setControlPointStride:]
    def control_point_stride=(control_point_stride : UInt64) : Nil
      self.send("setControlPointStride:", Void, control_point_stride)
    ensure
      Metal.keep_alive({self, control_point_stride})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor controlPointFormat]
    def control_point_format : AttributeFormat
      AttributeFormat.new(self.send("controlPointFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor setControlPointFormat:]
    def control_point_format=(control_point_format : AttributeFormat) : Nil
      self.send("setControlPointFormat:", Void, control_point_format.value)
    ensure
      Metal.keep_alive({self, control_point_format})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor radiusBuffers]
    def radius_buffers : LibMetal::Metal4BufferRange
      self.send("radiusBuffers", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor setRadiusBuffers:]
    def radius_buffers=(radius_buffers : LibMetal::Metal4BufferRange) : Nil
      self.send("setRadiusBuffers:", Void, radius_buffers)
    ensure
      Metal.keep_alive({self, radius_buffers})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor radiusFormat]
    def radius_format : AttributeFormat
      AttributeFormat.new(self.send("radiusFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor setRadiusFormat:]
    def radius_format=(radius_format : AttributeFormat) : Nil
      self.send("setRadiusFormat:", Void, radius_format.value)
    ensure
      Metal.keep_alive({self, radius_format})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor radiusStride]
    def radius_stride : UInt64
      self.send("radiusStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor setRadiusStride:]
    def radius_stride=(radius_stride : UInt64) : Nil
      self.send("setRadiusStride:", Void, radius_stride)
    ensure
      Metal.keep_alive({self, radius_stride})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor indexBuffer]
    def index_buffer : LibMetal::Metal4BufferRange
      self.send("indexBuffer", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor setIndexBuffer:]
    def index_buffer=(index_buffer : LibMetal::Metal4BufferRange) : Nil
      self.send("setIndexBuffer:", Void, index_buffer)
    ensure
      Metal.keep_alive({self, index_buffer})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor indexType]
    def index_type : IndexType
      IndexType.new(self.send("indexType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor setIndexType:]
    def index_type=(index_type : IndexType) : Nil
      self.send("setIndexType:", Void, index_type.value)
    ensure
      Metal.keep_alive({self, index_type})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor segmentCount]
    def segment_count : UInt64
      self.send("segmentCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor setSegmentCount:]
    def segment_count=(segment_count : UInt64) : Nil
      self.send("setSegmentCount:", Void, segment_count)
    ensure
      Metal.keep_alive({self, segment_count})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor segmentControlPointCount]
    def segment_control_point_count : UInt64
      self.send("segmentControlPointCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor setSegmentControlPointCount:]
    def segment_control_point_count=(segment_control_point_count : UInt64) : Nil
      self.send("setSegmentControlPointCount:", Void, segment_control_point_count)
    ensure
      Metal.keep_alive({self, segment_control_point_count})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor curveType]
    def curve_type : CurveType
      CurveType.new(self.send("curveType", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor setCurveType:]
    def curve_type=(curve_type : CurveType) : Nil
      self.send("setCurveType:", Void, curve_type.value)
    ensure
      Metal.keep_alive({self, curve_type})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor curveBasis]
    def curve_basis : CurveBasis
      CurveBasis.new(self.send("curveBasis", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor setCurveBasis:]
    def curve_basis=(curve_basis : CurveBasis) : Nil
      self.send("setCurveBasis:", Void, curve_basis.value)
    ensure
      Metal.keep_alive({self, curve_basis})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor curveEndCaps]
    def curve_end_caps : CurveEndCaps
      CurveEndCaps.new(self.send("curveEndCaps", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4AccelerationStructureMotionCurveGeometryDescriptor setCurveEndCaps:]
    def curve_end_caps=(curve_end_caps : CurveEndCaps) : Nil
      self.send("setCurveEndCaps:", Void, curve_end_caps.value)
    ensure
      Metal.keep_alive({self, curve_end_caps})
    end
  end

  class Metal4InstanceAccelerationStructureDescriptor < Metal4AccelerationStructureDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4InstanceAccelerationStructureDescriptor"), owned: true)
    end

    # -[MTL4InstanceAccelerationStructureDescriptor instanceDescriptorBuffer]
    def instance_descriptor_buffer : LibMetal::Metal4BufferRange
      self.send("instanceDescriptorBuffer", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4InstanceAccelerationStructureDescriptor setInstanceDescriptorBuffer:]
    def instance_descriptor_buffer=(instance_descriptor_buffer : LibMetal::Metal4BufferRange) : Nil
      self.send("setInstanceDescriptorBuffer:", Void, instance_descriptor_buffer)
    ensure
      Metal.keep_alive({self, instance_descriptor_buffer})
    end

    # -[MTL4InstanceAccelerationStructureDescriptor instanceDescriptorStride]
    def instance_descriptor_stride : UInt64
      self.send("instanceDescriptorStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4InstanceAccelerationStructureDescriptor setInstanceDescriptorStride:]
    def instance_descriptor_stride=(instance_descriptor_stride : UInt64) : Nil
      self.send("setInstanceDescriptorStride:", Void, instance_descriptor_stride)
    ensure
      Metal.keep_alive({self, instance_descriptor_stride})
    end

    # -[MTL4InstanceAccelerationStructureDescriptor instanceCount]
    def instance_count : UInt64
      self.send("instanceCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4InstanceAccelerationStructureDescriptor setInstanceCount:]
    def instance_count=(instance_count : UInt64) : Nil
      self.send("setInstanceCount:", Void, instance_count)
    ensure
      Metal.keep_alive({self, instance_count})
    end

    # -[MTL4InstanceAccelerationStructureDescriptor instanceDescriptorType]
    def instance_descriptor_type : AccelerationStructureInstanceDescriptorType
      AccelerationStructureInstanceDescriptorType.new(self.send("instanceDescriptorType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4InstanceAccelerationStructureDescriptor setInstanceDescriptorType:]
    def instance_descriptor_type=(instance_descriptor_type : AccelerationStructureInstanceDescriptorType) : Nil
      self.send("setInstanceDescriptorType:", Void, instance_descriptor_type.value)
    ensure
      Metal.keep_alive({self, instance_descriptor_type})
    end

    # -[MTL4InstanceAccelerationStructureDescriptor motionTransformBuffer]
    def motion_transform_buffer : LibMetal::Metal4BufferRange
      self.send("motionTransformBuffer", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4InstanceAccelerationStructureDescriptor setMotionTransformBuffer:]
    def motion_transform_buffer=(motion_transform_buffer : LibMetal::Metal4BufferRange) : Nil
      self.send("setMotionTransformBuffer:", Void, motion_transform_buffer)
    ensure
      Metal.keep_alive({self, motion_transform_buffer})
    end

    # -[MTL4InstanceAccelerationStructureDescriptor motionTransformCount]
    def motion_transform_count : UInt64
      self.send("motionTransformCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4InstanceAccelerationStructureDescriptor setMotionTransformCount:]
    def motion_transform_count=(motion_transform_count : UInt64) : Nil
      self.send("setMotionTransformCount:", Void, motion_transform_count)
    ensure
      Metal.keep_alive({self, motion_transform_count})
    end

    # -[MTL4InstanceAccelerationStructureDescriptor instanceTransformationMatrixLayout]
    def instance_transformation_matrix_layout : MatrixLayout
      MatrixLayout.new(self.send("instanceTransformationMatrixLayout", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4InstanceAccelerationStructureDescriptor setInstanceTransformationMatrixLayout:]
    def instance_transformation_matrix_layout=(instance_transformation_matrix_layout : MatrixLayout) : Nil
      self.send("setInstanceTransformationMatrixLayout:", Void, instance_transformation_matrix_layout.value)
    ensure
      Metal.keep_alive({self, instance_transformation_matrix_layout})
    end

    # -[MTL4InstanceAccelerationStructureDescriptor motionTransformType]
    def motion_transform_type : TransformType
      TransformType.new(self.send("motionTransformType", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4InstanceAccelerationStructureDescriptor setMotionTransformType:]
    def motion_transform_type=(motion_transform_type : TransformType) : Nil
      self.send("setMotionTransformType:", Void, motion_transform_type.value)
    ensure
      Metal.keep_alive({self, motion_transform_type})
    end

    # -[MTL4InstanceAccelerationStructureDescriptor motionTransformStride]
    def motion_transform_stride : UInt64
      self.send("motionTransformStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4InstanceAccelerationStructureDescriptor setMotionTransformStride:]
    def motion_transform_stride=(motion_transform_stride : UInt64) : Nil
      self.send("setMotionTransformStride:", Void, motion_transform_stride)
    ensure
      Metal.keep_alive({self, motion_transform_stride})
    end
  end

  class Metal4IndirectInstanceAccelerationStructureDescriptor < Metal4AccelerationStructureDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4IndirectInstanceAccelerationStructureDescriptor"), owned: true)
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor instanceDescriptorBuffer]
    def instance_descriptor_buffer : LibMetal::Metal4BufferRange
      self.send("instanceDescriptorBuffer", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor setInstanceDescriptorBuffer:]
    def instance_descriptor_buffer=(instance_descriptor_buffer : LibMetal::Metal4BufferRange) : Nil
      self.send("setInstanceDescriptorBuffer:", Void, instance_descriptor_buffer)
    ensure
      Metal.keep_alive({self, instance_descriptor_buffer})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor instanceDescriptorStride]
    def instance_descriptor_stride : UInt64
      self.send("instanceDescriptorStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor setInstanceDescriptorStride:]
    def instance_descriptor_stride=(instance_descriptor_stride : UInt64) : Nil
      self.send("setInstanceDescriptorStride:", Void, instance_descriptor_stride)
    ensure
      Metal.keep_alive({self, instance_descriptor_stride})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor maxInstanceCount]
    def max_instance_count : UInt64
      self.send("maxInstanceCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor setMaxInstanceCount:]
    def max_instance_count=(max_instance_count : UInt64) : Nil
      self.send("setMaxInstanceCount:", Void, max_instance_count)
    ensure
      Metal.keep_alive({self, max_instance_count})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor instanceCountBuffer]
    def instance_count_buffer : LibMetal::Metal4BufferRange
      self.send("instanceCountBuffer", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor setInstanceCountBuffer:]
    def instance_count_buffer=(instance_count_buffer : LibMetal::Metal4BufferRange) : Nil
      self.send("setInstanceCountBuffer:", Void, instance_count_buffer)
    ensure
      Metal.keep_alive({self, instance_count_buffer})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor instanceDescriptorType]
    def instance_descriptor_type : AccelerationStructureInstanceDescriptorType
      AccelerationStructureInstanceDescriptorType.new(self.send("instanceDescriptorType", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor setInstanceDescriptorType:]
    def instance_descriptor_type=(instance_descriptor_type : AccelerationStructureInstanceDescriptorType) : Nil
      self.send("setInstanceDescriptorType:", Void, instance_descriptor_type.value)
    ensure
      Metal.keep_alive({self, instance_descriptor_type})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor motionTransformBuffer]
    def motion_transform_buffer : LibMetal::Metal4BufferRange
      self.send("motionTransformBuffer", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor setMotionTransformBuffer:]
    def motion_transform_buffer=(motion_transform_buffer : LibMetal::Metal4BufferRange) : Nil
      self.send("setMotionTransformBuffer:", Void, motion_transform_buffer)
    ensure
      Metal.keep_alive({self, motion_transform_buffer})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor maxMotionTransformCount]
    def max_motion_transform_count : UInt64
      self.send("maxMotionTransformCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor setMaxMotionTransformCount:]
    def max_motion_transform_count=(max_motion_transform_count : UInt64) : Nil
      self.send("setMaxMotionTransformCount:", Void, max_motion_transform_count)
    ensure
      Metal.keep_alive({self, max_motion_transform_count})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor motionTransformCountBuffer]
    def motion_transform_count_buffer : LibMetal::Metal4BufferRange
      self.send("motionTransformCountBuffer", LibMetal::Metal4BufferRange)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor setMotionTransformCountBuffer:]
    def motion_transform_count_buffer=(motion_transform_count_buffer : LibMetal::Metal4BufferRange) : Nil
      self.send("setMotionTransformCountBuffer:", Void, motion_transform_count_buffer)
    ensure
      Metal.keep_alive({self, motion_transform_count_buffer})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor instanceTransformationMatrixLayout]
    def instance_transformation_matrix_layout : MatrixLayout
      MatrixLayout.new(self.send("instanceTransformationMatrixLayout", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor setInstanceTransformationMatrixLayout:]
    def instance_transformation_matrix_layout=(instance_transformation_matrix_layout : MatrixLayout) : Nil
      self.send("setInstanceTransformationMatrixLayout:", Void, instance_transformation_matrix_layout.value)
    ensure
      Metal.keep_alive({self, instance_transformation_matrix_layout})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor motionTransformType]
    def motion_transform_type : TransformType
      TransformType.new(self.send("motionTransformType", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor setMotionTransformType:]
    def motion_transform_type=(motion_transform_type : TransformType) : Nil
      self.send("setMotionTransformType:", Void, motion_transform_type.value)
    ensure
      Metal.keep_alive({self, motion_transform_type})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor motionTransformStride]
    def motion_transform_stride : UInt64
      self.send("motionTransformStride", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4IndirectInstanceAccelerationStructureDescriptor setMotionTransformStride:]
    def motion_transform_stride=(motion_transform_stride : UInt64) : Nil
      self.send("setMotionTransformStride:", Void, motion_transform_stride)
    ensure
      Metal.keep_alive({self, motion_transform_stride})
    end
  end

  class Metal4ComputeCommandEncoder < Metal4CommandEncoder
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTL4ComputeCommandEncoder stages]
    def stages : Stages
      Stages.new(self.send("stages", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4ComputeCommandEncoder setComputePipelineState:]
    def set_compute_pipeline_state(state : ComputePipelineState) : Nil
      retain_encoded(state)
      self.send("setComputePipelineState:", Void, state.to_unsafe)
    ensure
      Metal.keep_alive({self, state})
    end

    # -[MTL4ComputeCommandEncoder setThreadgroupMemoryLength:atIndex:]
    def set_threadgroup_memory_length_at_index(length : UInt64, index : UInt64) : Nil
      self.send("setThreadgroupMemoryLength:atIndex:", Void, length, index)
    ensure
      Metal.keep_alive({self, length, index})
    end

    # -[MTL4ComputeCommandEncoder setImageblockWidth:height:]
    def set_imageblock_width_height(width : UInt64, height : UInt64) : Nil
      self.send("setImageblockWidth:height:", Void, width, height)
    ensure
      Metal.keep_alive({self, width, height})
    end

    # -[MTL4ComputeCommandEncoder dispatchThreads:threadsPerThreadgroup:]
    def dispatch_threads_threads_per_threadgroup(threads_per_grid : LibMetal::Size, threads_per_threadgroup : LibMetal::Size) : Nil
      self.send("dispatchThreads:threadsPerThreadgroup:", Void, threads_per_grid, threads_per_threadgroup)
    ensure
      Metal.keep_alive({self, threads_per_grid, threads_per_threadgroup})
    end

    # -[MTL4ComputeCommandEncoder dispatchThreadgroups:threadsPerThreadgroup:]
    def dispatch_threadgroups_threads_per_threadgroup(threadgroups_per_grid : LibMetal::Size, threads_per_threadgroup : LibMetal::Size) : Nil
      self.send("dispatchThreadgroups:threadsPerThreadgroup:", Void, threadgroups_per_grid, threads_per_threadgroup)
    ensure
      Metal.keep_alive({self, threadgroups_per_grid, threads_per_threadgroup})
    end

    # -[MTL4ComputeCommandEncoder dispatchThreadgroupsWithIndirectBuffer:threadsPerThreadgroup:]
    def dispatch_threadgroups_with_indirect_buffer_threads_per_threadgroup(indirect_buffer : UInt64, threads_per_threadgroup : LibMetal::Size) : Nil
      self.send("dispatchThreadgroupsWithIndirectBuffer:threadsPerThreadgroup:", Void, indirect_buffer, threads_per_threadgroup)
    ensure
      Metal.keep_alive({self, indirect_buffer, threads_per_threadgroup})
    end

    # -[MTL4ComputeCommandEncoder dispatchThreadsWithIndirectBuffer:]
    def dispatch_threads_with_indirect_buffer(indirect_buffer : UInt64) : Nil
      self.send("dispatchThreadsWithIndirectBuffer:", Void, indirect_buffer)
    ensure
      Metal.keep_alive({self, indirect_buffer})
    end

    # -[MTL4ComputeCommandEncoder executeCommandsInBuffer:withRange:]
    def execute_commands_in_buffer_with_range(indirect_command_buffer : IndirectCommandBuffer, execution_range : LibMetal::Range) : Nil
      retain_encoded(indirect_command_buffer)
      self.send("executeCommandsInBuffer:withRange:", Void, indirect_command_buffer.to_unsafe, execution_range)
    ensure
      Metal.keep_alive({self, indirect_command_buffer, execution_range})
    end

    # -[MTL4ComputeCommandEncoder executeCommandsInBuffer:indirectBuffer:]
    def execute_commands_in_buffer_indirect_buffer(indirect_commandbuffer : IndirectCommandBuffer, indirect_range_buffer : UInt64) : Nil
      retain_encoded(indirect_commandbuffer)
      self.send("executeCommandsInBuffer:indirectBuffer:", Void, indirect_commandbuffer.to_unsafe, indirect_range_buffer)
    ensure
      Metal.keep_alive({self, indirect_commandbuffer, indirect_range_buffer})
    end

    # -[MTL4ComputeCommandEncoder copyFromTexture:toTexture:]
    def copy_from_texture_to_texture(source_texture : Texture, destination_texture : Texture) : Nil
      retain_encoded(source_texture)
      retain_encoded(destination_texture)
      self.send("copyFromTexture:toTexture:", Void, source_texture.to_unsafe, destination_texture.to_unsafe)
    ensure
      Metal.keep_alive({self, source_texture, destination_texture})
    end

    # -[MTL4ComputeCommandEncoder copyFromTexture:sourceSlice:sourceLevel:toTexture:destinationSlice:destinationLevel:sliceCount:levelCount:]
    def copy_from_texture_source_slice_source_level_to_texture_destination_slice_destination_level_slice_count_level_count(source_texture : Texture, source_slice : UInt64, source_level : UInt64, destination_texture : Texture, destination_slice : UInt64, destination_level : UInt64, slice_count : UInt64, level_count : UInt64) : Nil
      retain_encoded(source_texture)
      retain_encoded(destination_texture)
      self.send("copyFromTexture:sourceSlice:sourceLevel:toTexture:destinationSlice:destinationLevel:sliceCount:levelCount:", Void, source_texture.to_unsafe, source_slice, source_level, destination_texture.to_unsafe, destination_slice, destination_level, slice_count, level_count)
    ensure
      Metal.keep_alive({self, source_texture, source_slice, source_level, destination_texture, destination_slice, destination_level, slice_count, level_count})
    end

    # -[MTL4ComputeCommandEncoder copyFromTexture:sourceSlice:sourceLevel:sourceOrigin:sourceSize:toTexture:destinationSlice:destinationLevel:destinationOrigin:]
    def copy_from_texture_source_slice_source_level_source_origin_source_size_to_texture_destination_slice_destination_level_destination_origin(source_texture : Texture, source_slice : UInt64, source_level : UInt64, source_origin : LibMetal::Origin, source_size : LibMetal::Size, destination_texture : Texture, destination_slice : UInt64, destination_level : UInt64, destination_origin : LibMetal::Origin) : Nil
      retain_encoded(source_texture)
      retain_encoded(destination_texture)
      self.send("copyFromTexture:sourceSlice:sourceLevel:sourceOrigin:sourceSize:toTexture:destinationSlice:destinationLevel:destinationOrigin:", Void, source_texture.to_unsafe, source_slice, source_level, source_origin, source_size, destination_texture.to_unsafe, destination_slice, destination_level, destination_origin)
    ensure
      Metal.keep_alive({self, source_texture, source_slice, source_level, source_origin, source_size, destination_texture, destination_slice, destination_level, destination_origin})
    end

    # -[MTL4ComputeCommandEncoder copyFromTexture:sourceSlice:sourceLevel:sourceOrigin:sourceSize:toBuffer:destinationOffset:destinationBytesPerRow:destinationBytesPerImage:]
    def copy_from_texture_source_slice_source_level_source_origin_source_size_to_buffer_destination_offset_destination_bytes_per_row_destination_bytes_per_image(source_texture : Texture, source_slice : UInt64, source_level : UInt64, source_origin : LibMetal::Origin, source_size : LibMetal::Size, destination_buffer : Buffer, destination_offset : UInt64, destination_bytes_per_row : UInt64, destination_bytes_per_image : UInt64) : Nil
      retain_encoded(source_texture)
      retain_encoded(destination_buffer)
      self.send("copyFromTexture:sourceSlice:sourceLevel:sourceOrigin:sourceSize:toBuffer:destinationOffset:destinationBytesPerRow:destinationBytesPerImage:", Void, source_texture.to_unsafe, source_slice, source_level, source_origin, source_size, destination_buffer.to_unsafe, destination_offset, destination_bytes_per_row, destination_bytes_per_image)
    ensure
      Metal.keep_alive({self, source_texture, source_slice, source_level, source_origin, source_size, destination_buffer, destination_offset, destination_bytes_per_row, destination_bytes_per_image})
    end

    # -[MTL4ComputeCommandEncoder copyFromTexture:sourceSlice:sourceLevel:sourceOrigin:sourceSize:toBuffer:destinationOffset:destinationBytesPerRow:destinationBytesPerImage:options:]
    def copy_from_texture_source_slice_source_level_source_origin_source_size_to_buffer_destination_offset_destination_bytes_per_row_destination_bytes_per_image_options(source_texture : Texture, source_slice : UInt64, source_level : UInt64, source_origin : LibMetal::Origin, source_size : LibMetal::Size, destination_buffer : Buffer, destination_offset : UInt64, destination_bytes_per_row : UInt64, destination_bytes_per_image : UInt64, options : BlitOption) : Nil
      retain_encoded(source_texture)
      retain_encoded(destination_buffer)
      self.send("copyFromTexture:sourceSlice:sourceLevel:sourceOrigin:sourceSize:toBuffer:destinationOffset:destinationBytesPerRow:destinationBytesPerImage:options:", Void, source_texture.to_unsafe, source_slice, source_level, source_origin, source_size, destination_buffer.to_unsafe, destination_offset, destination_bytes_per_row, destination_bytes_per_image, options.value)
    ensure
      Metal.keep_alive({self, source_texture, source_slice, source_level, source_origin, source_size, destination_buffer, destination_offset, destination_bytes_per_row, destination_bytes_per_image, options})
    end

    # -[MTL4ComputeCommandEncoder copyFromBuffer:sourceOffset:toBuffer:destinationOffset:size:]
    def copy_from_buffer_source_offset_to_buffer_destination_offset_size(source_buffer : Buffer, source_offset : UInt64, destination_buffer : Buffer, destination_offset : UInt64, size : UInt64) : Nil
      retain_encoded(source_buffer)
      retain_encoded(destination_buffer)
      self.send("copyFromBuffer:sourceOffset:toBuffer:destinationOffset:size:", Void, source_buffer.to_unsafe, source_offset, destination_buffer.to_unsafe, destination_offset, size)
    ensure
      Metal.keep_alive({self, source_buffer, source_offset, destination_buffer, destination_offset, size})
    end

    # -[MTL4ComputeCommandEncoder copyFromBuffer:sourceOffset:sourceBytesPerRow:sourceBytesPerImage:sourceSize:toTexture:destinationSlice:destinationLevel:destinationOrigin:]
    def copy_from_buffer_source_offset_source_bytes_per_row_source_bytes_per_image_source_size_to_texture_destination_slice_destination_level_destination_origin(source_buffer : Buffer, source_offset : UInt64, source_bytes_per_row : UInt64, source_bytes_per_image : UInt64, source_size : LibMetal::Size, destination_texture : Texture, destination_slice : UInt64, destination_level : UInt64, destination_origin : LibMetal::Origin) : Nil
      retain_encoded(source_buffer)
      retain_encoded(destination_texture)
      self.send("copyFromBuffer:sourceOffset:sourceBytesPerRow:sourceBytesPerImage:sourceSize:toTexture:destinationSlice:destinationLevel:destinationOrigin:", Void, source_buffer.to_unsafe, source_offset, source_bytes_per_row, source_bytes_per_image, source_size, destination_texture.to_unsafe, destination_slice, destination_level, destination_origin)
    ensure
      Metal.keep_alive({self, source_buffer, source_offset, source_bytes_per_row, source_bytes_per_image, source_size, destination_texture, destination_slice, destination_level, destination_origin})
    end

    # -[MTL4ComputeCommandEncoder copyFromBuffer:sourceOffset:sourceBytesPerRow:sourceBytesPerImage:sourceSize:toTexture:destinationSlice:destinationLevel:destinationOrigin:options:]
    def copy_from_buffer_source_offset_source_bytes_per_row_source_bytes_per_image_source_size_to_texture_destination_slice_destination_level_destination_origin_options(source_buffer : Buffer, source_offset : UInt64, source_bytes_per_row : UInt64, source_bytes_per_image : UInt64, source_size : LibMetal::Size, destination_texture : Texture, destination_slice : UInt64, destination_level : UInt64, destination_origin : LibMetal::Origin, options : BlitOption) : Nil
      retain_encoded(source_buffer)
      retain_encoded(destination_texture)
      self.send("copyFromBuffer:sourceOffset:sourceBytesPerRow:sourceBytesPerImage:sourceSize:toTexture:destinationSlice:destinationLevel:destinationOrigin:options:", Void, source_buffer.to_unsafe, source_offset, source_bytes_per_row, source_bytes_per_image, source_size, destination_texture.to_unsafe, destination_slice, destination_level, destination_origin, options.value)
    ensure
      Metal.keep_alive({self, source_buffer, source_offset, source_bytes_per_row, source_bytes_per_image, source_size, destination_texture, destination_slice, destination_level, destination_origin, options})
    end

    # -[MTL4ComputeCommandEncoder copyFromTensor:sourceOrigin:sourceDimensions:toTensor:destinationOrigin:destinationDimensions:]
    def copy_from_tensor_source_origin_source_dimensions_to_tensor_destination_origin_destination_dimensions(source_tensor : Tensor, source_origin : TensorExtents, source_dimensions : TensorExtents, destination_tensor : Tensor, destination_origin : TensorExtents, destination_dimensions : TensorExtents) : Nil
      retain_encoded(source_tensor)
      retain_encoded(source_origin)
      retain_encoded(source_dimensions)
      retain_encoded(destination_tensor)
      retain_encoded(destination_origin)
      retain_encoded(destination_dimensions)
      self.send("copyFromTensor:sourceOrigin:sourceDimensions:toTensor:destinationOrigin:destinationDimensions:", Void, source_tensor.to_unsafe, source_origin.to_unsafe, source_dimensions.to_unsafe, destination_tensor.to_unsafe, destination_origin.to_unsafe, destination_dimensions.to_unsafe)
    ensure
      Metal.keep_alive({self, source_tensor, source_origin, source_dimensions, destination_tensor, destination_origin, destination_dimensions})
    end

    # -[MTL4ComputeCommandEncoder generateMipmapsForTexture:]
    def generate_mipmaps_for_texture(texture : Texture) : Nil
      retain_encoded(texture)
      self.send("generateMipmapsForTexture:", Void, texture.to_unsafe)
    ensure
      Metal.keep_alive({self, texture})
    end

    # -[MTL4ComputeCommandEncoder fillBuffer:range:value:]
    def fill_buffer_range_value(buffer : Buffer, range : LibMetal::Range, value : UInt8) : Nil
      retain_encoded(buffer)
      self.send("fillBuffer:range:value:", Void, buffer.to_unsafe, range, value)
    ensure
      Metal.keep_alive({self, buffer, range, value})
    end

    # -[MTL4ComputeCommandEncoder optimizeContentsForGPUAccess:]
    def optimize_contents_for_gpu_access(texture : Texture) : Nil
      retain_encoded(texture)
      self.send("optimizeContentsForGPUAccess:", Void, texture.to_unsafe)
    ensure
      Metal.keep_alive({self, texture})
    end

    # -[MTL4ComputeCommandEncoder optimizeContentsForGPUAccess:slice:level:]
    def optimize_contents_for_gpu_access_slice_level(texture : Texture, slice : UInt64, level : UInt64) : Nil
      retain_encoded(texture)
      self.send("optimizeContentsForGPUAccess:slice:level:", Void, texture.to_unsafe, slice, level)
    ensure
      Metal.keep_alive({self, texture, slice, level})
    end

    # -[MTL4ComputeCommandEncoder optimizeContentsForCPUAccess:]
    def optimize_contents_for_cpu_access(texture : Texture) : Nil
      retain_encoded(texture)
      self.send("optimizeContentsForCPUAccess:", Void, texture.to_unsafe)
    ensure
      Metal.keep_alive({self, texture})
    end

    # -[MTL4ComputeCommandEncoder optimizeContentsForCPUAccess:slice:level:]
    def optimize_contents_for_cpu_access_slice_level(texture : Texture, slice : UInt64, level : UInt64) : Nil
      retain_encoded(texture)
      self.send("optimizeContentsForCPUAccess:slice:level:", Void, texture.to_unsafe, slice, level)
    ensure
      Metal.keep_alive({self, texture, slice, level})
    end

    # -[MTL4ComputeCommandEncoder resetCommandsInBuffer:withRange:]
    def reset_commands_in_buffer_with_range(buffer : IndirectCommandBuffer, range : LibMetal::Range) : Nil
      retain_encoded(buffer)
      self.send("resetCommandsInBuffer:withRange:", Void, buffer.to_unsafe, range)
    ensure
      Metal.keep_alive({self, buffer, range})
    end

    # -[MTL4ComputeCommandEncoder copyIndirectCommandBuffer:sourceRange:destination:destinationIndex:]
    def copy_indirect_command_buffer_source_range_destination_destination_index(source : IndirectCommandBuffer, source_range : LibMetal::Range, destination : IndirectCommandBuffer, destination_index : UInt64) : Nil
      retain_encoded(source)
      retain_encoded(destination)
      self.send("copyIndirectCommandBuffer:sourceRange:destination:destinationIndex:", Void, source.to_unsafe, source_range, destination.to_unsafe, destination_index)
    ensure
      Metal.keep_alive({self, source, source_range, destination, destination_index})
    end

    # -[MTL4ComputeCommandEncoder optimizeIndirectCommandBuffer:withRange:]
    def optimize_indirect_command_buffer_with_range(indirect_command_buffer : IndirectCommandBuffer, range : LibMetal::Range) : Nil
      retain_encoded(indirect_command_buffer)
      self.send("optimizeIndirectCommandBuffer:withRange:", Void, indirect_command_buffer.to_unsafe, range)
    ensure
      Metal.keep_alive({self, indirect_command_buffer, range})
    end

    # -[MTL4ComputeCommandEncoder setArgumentTable:]
    def set_argument_table(argument_table : Metal4ArgumentTable | Nil) : Nil
      retain_encoded(argument_table)
      self.send("setArgumentTable:", Void, (argument_table ? argument_table.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, argument_table})
    end

    # -[MTL4ComputeCommandEncoder buildAccelerationStructure:descriptor:scratchBuffer:]
    def build_acceleration_structure_descriptor_scratch_buffer(acceleration_structure : AccelerationStructure, descriptor : Metal4AccelerationStructureDescriptor, scratch_buffer : LibMetal::Metal4BufferRange) : Nil
      retain_encoded(acceleration_structure)
      retain_encoded(descriptor)
      self.send("buildAccelerationStructure:descriptor:scratchBuffer:", Void, acceleration_structure.to_unsafe, descriptor.to_unsafe, scratch_buffer)
    ensure
      Metal.keep_alive({self, acceleration_structure, descriptor, scratch_buffer})
    end

    # -[MTL4ComputeCommandEncoder refitAccelerationStructure:descriptor:destination:scratchBuffer:]
    def refit_acceleration_structure_descriptor_destination_scratch_buffer(source_acceleration_structure : AccelerationStructure, descriptor : Metal4AccelerationStructureDescriptor, destination_acceleration_structure : AccelerationStructure | Nil, scratch_buffer : LibMetal::Metal4BufferRange) : Nil
      retain_encoded(source_acceleration_structure)
      retain_encoded(descriptor)
      retain_encoded(destination_acceleration_structure)
      self.send("refitAccelerationStructure:descriptor:destination:scratchBuffer:", Void, source_acceleration_structure.to_unsafe, descriptor.to_unsafe, (destination_acceleration_structure ? destination_acceleration_structure.to_unsafe : Pointer(Void).null), scratch_buffer)
    ensure
      Metal.keep_alive({self, source_acceleration_structure, descriptor, destination_acceleration_structure, scratch_buffer})
    end

    # -[MTL4ComputeCommandEncoder refitAccelerationStructure:descriptor:destination:scratchBuffer:options:]
    def refit_acceleration_structure_descriptor_destination_scratch_buffer_options(source_acceleration_structure : AccelerationStructure, descriptor : Metal4AccelerationStructureDescriptor, destination_acceleration_structure : AccelerationStructure | Nil, scratch_buffer : LibMetal::Metal4BufferRange, options : AccelerationStructureRefitOptions) : Nil
      retain_encoded(source_acceleration_structure)
      retain_encoded(descriptor)
      retain_encoded(destination_acceleration_structure)
      self.send("refitAccelerationStructure:descriptor:destination:scratchBuffer:options:", Void, source_acceleration_structure.to_unsafe, descriptor.to_unsafe, (destination_acceleration_structure ? destination_acceleration_structure.to_unsafe : Pointer(Void).null), scratch_buffer, options.value)
    ensure
      Metal.keep_alive({self, source_acceleration_structure, descriptor, destination_acceleration_structure, scratch_buffer, options})
    end

    # -[MTL4ComputeCommandEncoder copyAccelerationStructure:toAccelerationStructure:]
    def copy_acceleration_structure_to_acceleration_structure(source_acceleration_structure : AccelerationStructure, destination_acceleration_structure : AccelerationStructure) : Nil
      retain_encoded(source_acceleration_structure)
      retain_encoded(destination_acceleration_structure)
      self.send("copyAccelerationStructure:toAccelerationStructure:", Void, source_acceleration_structure.to_unsafe, destination_acceleration_structure.to_unsafe)
    ensure
      Metal.keep_alive({self, source_acceleration_structure, destination_acceleration_structure})
    end

    # -[MTL4ComputeCommandEncoder writeCompactedAccelerationStructureSize:toBuffer:]
    def write_compacted_acceleration_structure_size_to_buffer(acceleration_structure : AccelerationStructure, buffer : LibMetal::Metal4BufferRange) : Nil
      retain_encoded(acceleration_structure)
      self.send("writeCompactedAccelerationStructureSize:toBuffer:", Void, acceleration_structure.to_unsafe, buffer)
    ensure
      Metal.keep_alive({self, acceleration_structure, buffer})
    end

    # -[MTL4ComputeCommandEncoder copyAndCompactAccelerationStructure:toAccelerationStructure:]
    def copy_and_compact_acceleration_structure_to_acceleration_structure(source_acceleration_structure : AccelerationStructure, destination_acceleration_structure : AccelerationStructure) : Nil
      retain_encoded(source_acceleration_structure)
      retain_encoded(destination_acceleration_structure)
      self.send("copyAndCompactAccelerationStructure:toAccelerationStructure:", Void, source_acceleration_structure.to_unsafe, destination_acceleration_structure.to_unsafe)
    ensure
      Metal.keep_alive({self, source_acceleration_structure, destination_acceleration_structure})
    end

    # -[MTL4ComputeCommandEncoder writeTimestampWithGranularity:intoHeap:atIndex:]
    def write_timestamp_with_granularity_into_heap_at_index(granularity : Metal4TimestampGranularity, counter_heap : Metal4CounterHeap, index : UInt64) : Nil
      retain_encoded(counter_heap)
      self.send("writeTimestampWithGranularity:intoHeap:atIndex:", Void, granularity.value, counter_heap.to_unsafe, index)
    ensure
      Metal.keep_alive({self, granularity, counter_heap, index})
    end
  end

  class Metal4MachineLearningCommandEncoder < Metal4CommandEncoder
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTL4MachineLearningCommandEncoder setPipelineState:]
    def set_pipeline_state(pipeline_state : Metal4MachineLearningPipelineState) : Nil
      retain_encoded(pipeline_state)
      self.send("setPipelineState:", Void, pipeline_state.to_unsafe)
    ensure
      Metal.keep_alive({self, pipeline_state})
    end

    # -[MTL4MachineLearningCommandEncoder setArgumentTable:]
    def set_argument_table(argument_table : Metal4ArgumentTable | Nil) : Nil
      retain_encoded(argument_table)
      self.send("setArgumentTable:", Void, (argument_table ? argument_table.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, argument_table})
    end

    # -[MTL4MachineLearningCommandEncoder dispatchNetworkWithIntermediatesHeap:]
    def dispatch_network_with_intermediates_heap(heap : Heap) : Nil
      retain_encoded(heap)
      self.send("dispatchNetworkWithIntermediatesHeap:", Void, heap.to_unsafe)
    ensure
      Metal.keep_alive({self, heap})
    end
  end

  class Metal4LibraryDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4LibraryDescriptor"), owned: true)
    end

    # -[MTL4LibraryDescriptor source]
    def source : String | Nil
      Object.read_string(self.send("source", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4LibraryDescriptor setSource:]
    def source=(source : String | Nil) : Nil
      self.send("setSource:", Void, Object.string_handle(source))
    ensure
      Metal.keep_alive({self, source})
    end

    # -[MTL4LibraryDescriptor options]
    def options : CompileOptions | Nil
      CompileOptions.from_native(self.send("options", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4LibraryDescriptor setOptions:]
    def options=(options : CompileOptions | Nil) : Nil
      self.send("setOptions:", Void, (options ? options.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, options})
    end

    # -[MTL4LibraryDescriptor name]
    def name : String | Nil
      Object.read_string(self.send("name", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4LibraryDescriptor setName:]
    def name=(name : String | Nil) : Nil
      self.send("setName:", Void, Object.string_handle(name))
    ensure
      Metal.keep_alive({self, name})
    end
  end

  class Metal4FunctionDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4FunctionDescriptor"), owned: true)
    end
  end

  class Metal4LibraryFunctionDescriptor < Metal4FunctionDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4LibraryFunctionDescriptor"), owned: true)
    end

    # -[MTL4LibraryFunctionDescriptor name]
    def name : String | Nil
      Object.read_string(self.send("name", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4LibraryFunctionDescriptor setName:]
    def name=(name : String | Nil) : Nil
      self.send("setName:", Void, Object.string_handle(name))
    ensure
      Metal.keep_alive({self, name})
    end

    # -[MTL4LibraryFunctionDescriptor library]
    def library : Library | Nil
      Library.from_native(self.send("library", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4LibraryFunctionDescriptor setLibrary:]
    def library=(library : Library | Nil) : Nil
      self.send("setLibrary:", Void, (library ? library.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, library})
    end
  end

  class Metal4SpecializedFunctionDescriptor < Metal4FunctionDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4SpecializedFunctionDescriptor"), owned: true)
    end

    # -[MTL4SpecializedFunctionDescriptor functionDescriptor]
    def function_descriptor : Metal4FunctionDescriptor | Nil
      Metal4FunctionDescriptor.from_native(self.send("functionDescriptor", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4SpecializedFunctionDescriptor setFunctionDescriptor:]
    def function_descriptor=(function_descriptor : Metal4FunctionDescriptor | Nil) : Nil
      self.send("setFunctionDescriptor:", Void, (function_descriptor ? function_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, function_descriptor})
    end

    # -[MTL4SpecializedFunctionDescriptor specializedName]
    def specialized_name : String | Nil
      Object.read_string(self.send("specializedName", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4SpecializedFunctionDescriptor setSpecializedName:]
    def specialized_name=(specialized_name : String | Nil) : Nil
      self.send("setSpecializedName:", Void, Object.string_handle(specialized_name))
    ensure
      Metal.keep_alive({self, specialized_name})
    end

    # -[MTL4SpecializedFunctionDescriptor constantValues]
    def constant_values : FunctionConstantValues | Nil
      FunctionConstantValues.from_native(self.send("constantValues", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4SpecializedFunctionDescriptor setConstantValues:]
    def constant_values=(constant_values : FunctionConstantValues | Nil) : Nil
      self.send("setConstantValues:", Void, (constant_values ? constant_values.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, constant_values})
    end
  end

  class Metal4StitchedFunctionDescriptor < Metal4FunctionDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4StitchedFunctionDescriptor"), owned: true)
    end

    # -[MTL4StitchedFunctionDescriptor functionGraph]
    def function_graph : FunctionStitchingGraph | Nil
      FunctionStitchingGraph.from_native(self.send("functionGraph", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4StitchedFunctionDescriptor setFunctionGraph:]
    def function_graph=(function_graph : FunctionStitchingGraph | Nil) : Nil
      self.send("setFunctionGraph:", Void, (function_graph ? function_graph.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, function_graph})
    end

    # -[MTL4StitchedFunctionDescriptor functionDescriptors]
    def function_descriptors : NativeArray(Metal4FunctionDescriptor) | Nil
      NativeArray(Metal4FunctionDescriptor).from_native(self.send("functionDescriptors", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4StitchedFunctionDescriptor setFunctionDescriptors:]
    def function_descriptors=(function_descriptors : NativeArray(Metal4FunctionDescriptor) | Nil) : Nil
      self.send("setFunctionDescriptors:", Void, (function_descriptors ? function_descriptors.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, function_descriptors})
    end
  end

  class Metal4PipelineOptions < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4PipelineOptions"), owned: true)
    end

    # -[MTL4PipelineOptions shaderValidation]
    def shader_validation : ShaderValidation
      ShaderValidation.new(self.send("shaderValidation", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4PipelineOptions setShaderValidation:]
    def shader_validation=(shader_validation : ShaderValidation) : Nil
      self.send("setShaderValidation:", Void, shader_validation.value)
    ensure
      Metal.keep_alive({self, shader_validation})
    end

    # -[MTL4PipelineOptions shaderReflection]
    def shader_reflection : Metal4ShaderReflection
      Metal4ShaderReflection.new(self.send("shaderReflection", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4PipelineOptions setShaderReflection:]
    def shader_reflection=(shader_reflection : Metal4ShaderReflection) : Nil
      self.send("setShaderReflection:", Void, shader_reflection.value)
    ensure
      Metal.keep_alive({self, shader_reflection})
    end
  end

  class Metal4PipelineDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4PipelineDescriptor"), owned: true)
    end

    # -[MTL4PipelineDescriptor label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4PipelineDescriptor setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTL4PipelineDescriptor options]
    def options : Metal4PipelineOptions | Nil
      Metal4PipelineOptions.from_native(self.send("options", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4PipelineDescriptor setOptions:]
    def options=(options : Metal4PipelineOptions | Nil) : Nil
      self.send("setOptions:", Void, (options ? options.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, options})
    end
  end

  class Metal4ComputePipelineDescriptor < Metal4PipelineDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4ComputePipelineDescriptor"), owned: true)
    end

    # -[MTL4ComputePipelineDescriptor reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4ComputePipelineDescriptor computeFunctionDescriptor]
    def compute_function_descriptor : Metal4FunctionDescriptor | Nil
      Metal4FunctionDescriptor.from_native(self.send("computeFunctionDescriptor", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4ComputePipelineDescriptor setComputeFunctionDescriptor:]
    def compute_function_descriptor=(compute_function_descriptor : Metal4FunctionDescriptor | Nil) : Nil
      self.send("setComputeFunctionDescriptor:", Void, (compute_function_descriptor ? compute_function_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, compute_function_descriptor})
    end

    # -[MTL4ComputePipelineDescriptor threadGroupSizeIsMultipleOfThreadExecutionWidth]
    def thread_group_size_is_multiple_of_thread_execution_width : Bool
      self.send("threadGroupSizeIsMultipleOfThreadExecutionWidth", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4ComputePipelineDescriptor setThreadGroupSizeIsMultipleOfThreadExecutionWidth:]
    def thread_group_size_is_multiple_of_thread_execution_width=(thread_group_size_is_multiple_of_thread_execution_width : Bool) : Nil
      self.send("setThreadGroupSizeIsMultipleOfThreadExecutionWidth:", Void, thread_group_size_is_multiple_of_thread_execution_width)
    ensure
      Metal.keep_alive({self, thread_group_size_is_multiple_of_thread_execution_width})
    end

    # -[MTL4ComputePipelineDescriptor maxTotalThreadsPerThreadgroup]
    def max_total_threads_per_threadgroup : UInt64
      self.send("maxTotalThreadsPerThreadgroup", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4ComputePipelineDescriptor setMaxTotalThreadsPerThreadgroup:]
    def max_total_threads_per_threadgroup=(max_total_threads_per_threadgroup : UInt64) : Nil
      self.send("setMaxTotalThreadsPerThreadgroup:", Void, max_total_threads_per_threadgroup)
    ensure
      Metal.keep_alive({self, max_total_threads_per_threadgroup})
    end

    # -[MTL4ComputePipelineDescriptor requiredThreadsPerThreadgroup]
    def required_threads_per_threadgroup : LibMetal::Size
      self.send("requiredThreadsPerThreadgroup", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4ComputePipelineDescriptor setRequiredThreadsPerThreadgroup:]
    def required_threads_per_threadgroup=(required_threads_per_threadgroup : LibMetal::Size) : Nil
      self.send("setRequiredThreadsPerThreadgroup:", Void, required_threads_per_threadgroup)
    ensure
      Metal.keep_alive({self, required_threads_per_threadgroup})
    end

    # -[MTL4ComputePipelineDescriptor supportBinaryLinking]
    def support_binary_linking : Bool
      self.send("supportBinaryLinking", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4ComputePipelineDescriptor setSupportBinaryLinking:]
    def support_binary_linking=(support_binary_linking : Bool) : Nil
      self.send("setSupportBinaryLinking:", Void, support_binary_linking)
    ensure
      Metal.keep_alive({self, support_binary_linking})
    end

    # -[MTL4ComputePipelineDescriptor staticLinkingDescriptor]
    def static_linking_descriptor : Metal4StaticLinkingDescriptor | Nil
      Metal4StaticLinkingDescriptor.from_native(self.send("staticLinkingDescriptor", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4ComputePipelineDescriptor setStaticLinkingDescriptor:]
    def static_linking_descriptor=(static_linking_descriptor : Metal4StaticLinkingDescriptor | Nil) : Nil
      self.send("setStaticLinkingDescriptor:", Void, (static_linking_descriptor ? static_linking_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, static_linking_descriptor})
    end

    # -[MTL4ComputePipelineDescriptor supportIndirectCommandBuffers]
    def support_indirect_command_buffers : Metal4IndirectCommandBufferSupportState
      Metal4IndirectCommandBufferSupportState.new(self.send("supportIndirectCommandBuffers", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4ComputePipelineDescriptor setSupportIndirectCommandBuffers:]
    def support_indirect_command_buffers=(support_indirect_command_buffers : Metal4IndirectCommandBufferSupportState) : Nil
      self.send("setSupportIndirectCommandBuffers:", Void, support_indirect_command_buffers.value)
    ensure
      Metal.keep_alive({self, support_indirect_command_buffers})
    end
  end

  class Metal4RenderPipelineColorAttachmentDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4RenderPipelineColorAttachmentDescriptor"), owned: true)
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor pixelFormat]
    def pixel_format : PixelFormat
      PixelFormat.new(self.send("pixelFormat", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor setPixelFormat:]
    def pixel_format=(pixel_format : PixelFormat) : Nil
      self.send("setPixelFormat:", Void, pixel_format.value)
    ensure
      Metal.keep_alive({self, pixel_format})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor blendingState]
    def blending_state : Metal4BlendState
      Metal4BlendState.new(self.send("blendingState", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor setBlendingState:]
    def blending_state=(blending_state : Metal4BlendState) : Nil
      self.send("setBlendingState:", Void, blending_state.value)
    ensure
      Metal.keep_alive({self, blending_state})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor sourceRGBBlendFactor]
    def source_rgb_blend_factor : BlendFactor
      BlendFactor.new(self.send("sourceRGBBlendFactor", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor setSourceRGBBlendFactor:]
    def source_rgb_blend_factor=(source_rgb_blend_factor : BlendFactor) : Nil
      self.send("setSourceRGBBlendFactor:", Void, source_rgb_blend_factor.value)
    ensure
      Metal.keep_alive({self, source_rgb_blend_factor})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor destinationRGBBlendFactor]
    def destination_rgb_blend_factor : BlendFactor
      BlendFactor.new(self.send("destinationRGBBlendFactor", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor setDestinationRGBBlendFactor:]
    def destination_rgb_blend_factor=(destination_rgb_blend_factor : BlendFactor) : Nil
      self.send("setDestinationRGBBlendFactor:", Void, destination_rgb_blend_factor.value)
    ensure
      Metal.keep_alive({self, destination_rgb_blend_factor})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor rgbBlendOperation]
    def rgb_blend_operation : BlendOperation
      BlendOperation.new(self.send("rgbBlendOperation", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor setRgbBlendOperation:]
    def rgb_blend_operation=(rgb_blend_operation : BlendOperation) : Nil
      self.send("setRgbBlendOperation:", Void, rgb_blend_operation.value)
    ensure
      Metal.keep_alive({self, rgb_blend_operation})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor sourceAlphaBlendFactor]
    def source_alpha_blend_factor : BlendFactor
      BlendFactor.new(self.send("sourceAlphaBlendFactor", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor setSourceAlphaBlendFactor:]
    def source_alpha_blend_factor=(source_alpha_blend_factor : BlendFactor) : Nil
      self.send("setSourceAlphaBlendFactor:", Void, source_alpha_blend_factor.value)
    ensure
      Metal.keep_alive({self, source_alpha_blend_factor})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor destinationAlphaBlendFactor]
    def destination_alpha_blend_factor : BlendFactor
      BlendFactor.new(self.send("destinationAlphaBlendFactor", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor setDestinationAlphaBlendFactor:]
    def destination_alpha_blend_factor=(destination_alpha_blend_factor : BlendFactor) : Nil
      self.send("setDestinationAlphaBlendFactor:", Void, destination_alpha_blend_factor.value)
    ensure
      Metal.keep_alive({self, destination_alpha_blend_factor})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor alphaBlendOperation]
    def alpha_blend_operation : BlendOperation
      BlendOperation.new(self.send("alphaBlendOperation", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor setAlphaBlendOperation:]
    def alpha_blend_operation=(alpha_blend_operation : BlendOperation) : Nil
      self.send("setAlphaBlendOperation:", Void, alpha_blend_operation.value)
    ensure
      Metal.keep_alive({self, alpha_blend_operation})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor writeMask]
    def write_mask : ColorWriteMask
      ColorWriteMask.new(self.send("writeMask", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptor setWriteMask:]
    def write_mask=(write_mask : ColorWriteMask) : Nil
      self.send("setWriteMask:", Void, write_mask.value)
    ensure
      Metal.keep_alive({self, write_mask})
    end
  end

  class Metal4RenderPipelineColorAttachmentDescriptorArray < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4RenderPipelineColorAttachmentDescriptorArray"), owned: true)
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptorArray objectAtIndexedSubscript:]
    def object_at_indexed_subscript(attachment_index : UInt64) : Metal4RenderPipelineColorAttachmentDescriptor
      Metal4RenderPipelineColorAttachmentDescriptor.from_native(self.send("objectAtIndexedSubscript:", Pointer(Void), attachment_index), owned: false).not_nil!
    ensure
      Metal.keep_alive({self, attachment_index})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptorArray setObject:atIndexedSubscript:]
    def set_object_at_indexed_subscript(attachment : Metal4RenderPipelineColorAttachmentDescriptor | Nil, attachment_index : UInt64) : Nil
      self.send("setObject:atIndexedSubscript:", Void, (attachment ? attachment.to_unsafe : Pointer(Void).null), attachment_index)
    ensure
      Metal.keep_alive({self, attachment, attachment_index})
    end

    # -[MTL4RenderPipelineColorAttachmentDescriptorArray reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end
  end

  class Metal4RenderPipelineBinaryFunctionsDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4RenderPipelineBinaryFunctionsDescriptor"), owned: true)
    end

    # -[MTL4RenderPipelineBinaryFunctionsDescriptor reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineBinaryFunctionsDescriptor vertexAdditionalBinaryFunctions]
    def vertex_additional_binary_functions : NativeArray(Metal4BinaryFunction) | Nil
      NativeArray(Metal4BinaryFunction).from_native(self.send("vertexAdditionalBinaryFunctions", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineBinaryFunctionsDescriptor setVertexAdditionalBinaryFunctions:]
    def vertex_additional_binary_functions=(vertex_additional_binary_functions : NativeArray(Metal4BinaryFunction) | Nil) : Nil
      self.send("setVertexAdditionalBinaryFunctions:", Void, (vertex_additional_binary_functions ? vertex_additional_binary_functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, vertex_additional_binary_functions})
    end

    # -[MTL4RenderPipelineBinaryFunctionsDescriptor fragmentAdditionalBinaryFunctions]
    def fragment_additional_binary_functions : NativeArray(Metal4BinaryFunction) | Nil
      NativeArray(Metal4BinaryFunction).from_native(self.send("fragmentAdditionalBinaryFunctions", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineBinaryFunctionsDescriptor setFragmentAdditionalBinaryFunctions:]
    def fragment_additional_binary_functions=(fragment_additional_binary_functions : NativeArray(Metal4BinaryFunction) | Nil) : Nil
      self.send("setFragmentAdditionalBinaryFunctions:", Void, (fragment_additional_binary_functions ? fragment_additional_binary_functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, fragment_additional_binary_functions})
    end

    # -[MTL4RenderPipelineBinaryFunctionsDescriptor tileAdditionalBinaryFunctions]
    def tile_additional_binary_functions : NativeArray(Metal4BinaryFunction) | Nil
      NativeArray(Metal4BinaryFunction).from_native(self.send("tileAdditionalBinaryFunctions", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineBinaryFunctionsDescriptor setTileAdditionalBinaryFunctions:]
    def tile_additional_binary_functions=(tile_additional_binary_functions : NativeArray(Metal4BinaryFunction) | Nil) : Nil
      self.send("setTileAdditionalBinaryFunctions:", Void, (tile_additional_binary_functions ? tile_additional_binary_functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, tile_additional_binary_functions})
    end

    # -[MTL4RenderPipelineBinaryFunctionsDescriptor objectAdditionalBinaryFunctions]
    def object_additional_binary_functions : NativeArray(Metal4BinaryFunction) | Nil
      NativeArray(Metal4BinaryFunction).from_native(self.send("objectAdditionalBinaryFunctions", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineBinaryFunctionsDescriptor setObjectAdditionalBinaryFunctions:]
    def object_additional_binary_functions=(object_additional_binary_functions : NativeArray(Metal4BinaryFunction) | Nil) : Nil
      self.send("setObjectAdditionalBinaryFunctions:", Void, (object_additional_binary_functions ? object_additional_binary_functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, object_additional_binary_functions})
    end

    # -[MTL4RenderPipelineBinaryFunctionsDescriptor meshAdditionalBinaryFunctions]
    def mesh_additional_binary_functions : NativeArray(Metal4BinaryFunction) | Nil
      NativeArray(Metal4BinaryFunction).from_native(self.send("meshAdditionalBinaryFunctions", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineBinaryFunctionsDescriptor setMeshAdditionalBinaryFunctions:]
    def mesh_additional_binary_functions=(mesh_additional_binary_functions : NativeArray(Metal4BinaryFunction) | Nil) : Nil
      self.send("setMeshAdditionalBinaryFunctions:", Void, (mesh_additional_binary_functions ? mesh_additional_binary_functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, mesh_additional_binary_functions})
    end
  end

  class Metal4RenderPipelineDescriptor < Metal4PipelineDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4RenderPipelineDescriptor"), owned: true)
    end

    # -[MTL4RenderPipelineDescriptor reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDescriptor vertexFunctionDescriptor]
    def vertex_function_descriptor : Metal4FunctionDescriptor | Nil
      Metal4FunctionDescriptor.from_native(self.send("vertexFunctionDescriptor", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDescriptor setVertexFunctionDescriptor:]
    def vertex_function_descriptor=(vertex_function_descriptor : Metal4FunctionDescriptor | Nil) : Nil
      self.send("setVertexFunctionDescriptor:", Void, (vertex_function_descriptor ? vertex_function_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, vertex_function_descriptor})
    end

    # -[MTL4RenderPipelineDescriptor fragmentFunctionDescriptor]
    def fragment_function_descriptor : Metal4FunctionDescriptor | Nil
      Metal4FunctionDescriptor.from_native(self.send("fragmentFunctionDescriptor", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDescriptor setFragmentFunctionDescriptor:]
    def fragment_function_descriptor=(fragment_function_descriptor : Metal4FunctionDescriptor | Nil) : Nil
      self.send("setFragmentFunctionDescriptor:", Void, (fragment_function_descriptor ? fragment_function_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, fragment_function_descriptor})
    end

    # -[MTL4RenderPipelineDescriptor vertexDescriptor]
    def vertex_descriptor : VertexDescriptor | Nil
      VertexDescriptor.from_native(self.send("vertexDescriptor", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDescriptor setVertexDescriptor:]
    def vertex_descriptor=(vertex_descriptor : VertexDescriptor | Nil) : Nil
      self.send("setVertexDescriptor:", Void, (vertex_descriptor ? vertex_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, vertex_descriptor})
    end

    # -[MTL4RenderPipelineDescriptor rasterSampleCount]
    def raster_sample_count : UInt64
      self.send("rasterSampleCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDescriptor setRasterSampleCount:]
    def raster_sample_count=(raster_sample_count : UInt64) : Nil
      self.send("setRasterSampleCount:", Void, raster_sample_count)
    ensure
      Metal.keep_alive({self, raster_sample_count})
    end

    # -[MTL4RenderPipelineDescriptor alphaToCoverageState]
    def alpha_to_coverage_state : Metal4AlphaToCoverageState
      Metal4AlphaToCoverageState.new(self.send("alphaToCoverageState", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDescriptor setAlphaToCoverageState:]
    def alpha_to_coverage_state=(alpha_to_coverage_state : Metal4AlphaToCoverageState) : Nil
      self.send("setAlphaToCoverageState:", Void, alpha_to_coverage_state.value)
    ensure
      Metal.keep_alive({self, alpha_to_coverage_state})
    end

    # -[MTL4RenderPipelineDescriptor alphaToOneState]
    def alpha_to_one_state : Metal4AlphaToOneState
      Metal4AlphaToOneState.new(self.send("alphaToOneState", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDescriptor setAlphaToOneState:]
    def alpha_to_one_state=(alpha_to_one_state : Metal4AlphaToOneState) : Nil
      self.send("setAlphaToOneState:", Void, alpha_to_one_state.value)
    ensure
      Metal.keep_alive({self, alpha_to_one_state})
    end

    # -[MTL4RenderPipelineDescriptor isRasterizationEnabled]
    def rasterization_enabled : Bool
      self.send("isRasterizationEnabled", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDescriptor setRasterizationEnabled:]
    def rasterization_enabled=(rasterization_enabled : Bool) : Nil
      self.send("setRasterizationEnabled:", Void, rasterization_enabled)
    ensure
      Metal.keep_alive({self, rasterization_enabled})
    end

    # -[MTL4RenderPipelineDescriptor maxVertexAmplificationCount]
    def max_vertex_amplification_count : UInt64
      self.send("maxVertexAmplificationCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDescriptor setMaxVertexAmplificationCount:]
    def max_vertex_amplification_count=(max_vertex_amplification_count : UInt64) : Nil
      self.send("setMaxVertexAmplificationCount:", Void, max_vertex_amplification_count)
    ensure
      Metal.keep_alive({self, max_vertex_amplification_count})
    end

    # -[MTL4RenderPipelineDescriptor colorAttachments]
    def color_attachments : Metal4RenderPipelineColorAttachmentDescriptorArray
      Metal4RenderPipelineColorAttachmentDescriptorArray.from_native(self.send("colorAttachments", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDescriptor inputPrimitiveTopology]
    def input_primitive_topology : PrimitiveTopologyClass
      PrimitiveTopologyClass.new(self.send("inputPrimitiveTopology", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDescriptor setInputPrimitiveTopology:]
    def input_primitive_topology=(input_primitive_topology : PrimitiveTopologyClass) : Nil
      self.send("setInputPrimitiveTopology:", Void, input_primitive_topology.value)
    ensure
      Metal.keep_alive({self, input_primitive_topology})
    end

    # -[MTL4RenderPipelineDescriptor vertexStaticLinkingDescriptor]
    def vertex_static_linking_descriptor : Metal4StaticLinkingDescriptor
      Metal4StaticLinkingDescriptor.from_native(self.send("vertexStaticLinkingDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDescriptor setVertexStaticLinkingDescriptor:]
    def vertex_static_linking_descriptor=(vertex_static_linking_descriptor : Metal4StaticLinkingDescriptor | Nil) : Nil
      self.send("setVertexStaticLinkingDescriptor:", Void, (vertex_static_linking_descriptor ? vertex_static_linking_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, vertex_static_linking_descriptor})
    end

    # -[MTL4RenderPipelineDescriptor fragmentStaticLinkingDescriptor]
    def fragment_static_linking_descriptor : Metal4StaticLinkingDescriptor
      Metal4StaticLinkingDescriptor.from_native(self.send("fragmentStaticLinkingDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDescriptor setFragmentStaticLinkingDescriptor:]
    def fragment_static_linking_descriptor=(fragment_static_linking_descriptor : Metal4StaticLinkingDescriptor | Nil) : Nil
      self.send("setFragmentStaticLinkingDescriptor:", Void, (fragment_static_linking_descriptor ? fragment_static_linking_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, fragment_static_linking_descriptor})
    end

    # -[MTL4RenderPipelineDescriptor supportVertexBinaryLinking]
    def support_vertex_binary_linking : Bool
      self.send("supportVertexBinaryLinking", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDescriptor setSupportVertexBinaryLinking:]
    def support_vertex_binary_linking=(support_vertex_binary_linking : Bool) : Nil
      self.send("setSupportVertexBinaryLinking:", Void, support_vertex_binary_linking)
    ensure
      Metal.keep_alive({self, support_vertex_binary_linking})
    end

    # -[MTL4RenderPipelineDescriptor supportFragmentBinaryLinking]
    def support_fragment_binary_linking : Bool
      self.send("supportFragmentBinaryLinking", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDescriptor setSupportFragmentBinaryLinking:]
    def support_fragment_binary_linking=(support_fragment_binary_linking : Bool) : Nil
      self.send("setSupportFragmentBinaryLinking:", Void, support_fragment_binary_linking)
    ensure
      Metal.keep_alive({self, support_fragment_binary_linking})
    end

    # -[MTL4RenderPipelineDescriptor colorAttachmentMappingState]
    def color_attachment_mapping_state : Metal4LogicalToPhysicalColorAttachmentMappingState
      Metal4LogicalToPhysicalColorAttachmentMappingState.new(self.send("colorAttachmentMappingState", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDescriptor setColorAttachmentMappingState:]
    def color_attachment_mapping_state=(color_attachment_mapping_state : Metal4LogicalToPhysicalColorAttachmentMappingState) : Nil
      self.send("setColorAttachmentMappingState:", Void, color_attachment_mapping_state.value)
    ensure
      Metal.keep_alive({self, color_attachment_mapping_state})
    end

    # -[MTL4RenderPipelineDescriptor supportIndirectCommandBuffers]
    def support_indirect_command_buffers : Metal4IndirectCommandBufferSupportState
      Metal4IndirectCommandBufferSupportState.new(self.send("supportIndirectCommandBuffers", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDescriptor setSupportIndirectCommandBuffers:]
    def support_indirect_command_buffers=(support_indirect_command_buffers : Metal4IndirectCommandBufferSupportState) : Nil
      self.send("setSupportIndirectCommandBuffers:", Void, support_indirect_command_buffers.value)
    ensure
      Metal.keep_alive({self, support_indirect_command_buffers})
    end
  end

  class Metal4MachineLearningPipelineDescriptor < Metal4PipelineDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4MachineLearningPipelineDescriptor"), owned: true)
    end

    # -[MTL4MachineLearningPipelineDescriptor setInputDimensions:atBufferIndex:]
    def set_input_dimensions_at_buffer_index(dimensions : TensorExtents | Nil, buffer_index : Int64) : Nil
      self.send("setInputDimensions:atBufferIndex:", Void, (dimensions ? dimensions.to_unsafe : Pointer(Void).null), buffer_index)
    ensure
      Metal.keep_alive({self, dimensions, buffer_index})
    end

    # -[MTL4MachineLearningPipelineDescriptor setInputDimensions:withRange:]
    def set_input_dimensions_with_range(dimensions : NativeArray(TensorExtents), range : LibMetal::Range) : Nil
      self.send("setInputDimensions:withRange:", Void, dimensions.to_unsafe, range)
    ensure
      Metal.keep_alive({self, dimensions, range})
    end

    # -[MTL4MachineLearningPipelineDescriptor inputDimensionsAtBufferIndex:]
    def input_dimensions_at_buffer_index(buffer_index : Int64) : TensorExtents | Nil
      TensorExtents.from_native(self.send("inputDimensionsAtBufferIndex:", Pointer(Void), buffer_index), owned: false)
    ensure
      Metal.keep_alive({self, buffer_index})
    end

    # -[MTL4MachineLearningPipelineDescriptor reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MachineLearningPipelineDescriptor label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MachineLearningPipelineDescriptor setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end

    # -[MTL4MachineLearningPipelineDescriptor machineLearningFunctionDescriptor]
    def machine_learning_function_descriptor : Metal4FunctionDescriptor | Nil
      Metal4FunctionDescriptor.from_native(self.send("machineLearningFunctionDescriptor", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MachineLearningPipelineDescriptor setMachineLearningFunctionDescriptor:]
    def machine_learning_function_descriptor=(machine_learning_function_descriptor : Metal4FunctionDescriptor | Nil) : Nil
      self.send("setMachineLearningFunctionDescriptor:", Void, (machine_learning_function_descriptor ? machine_learning_function_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, machine_learning_function_descriptor})
    end
  end

  class Metal4MachineLearningPipelineReflection < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4MachineLearningPipelineReflection"), owned: true)
    end

    # -[MTL4MachineLearningPipelineReflection bindings]
    def bindings : NativeArray(Binding)
      NativeArray(Binding).from_native(self.send("bindings", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end
  end

  class Metal4MachineLearningPipelineState < Allocation
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTL4MachineLearningPipelineState label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MachineLearningPipelineState device]
    def device : Device
      Device.from_native(self.send("device", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MachineLearningPipelineState reflection]
    def reflection : Metal4MachineLearningPipelineReflection | Nil
      Metal4MachineLearningPipelineReflection.from_native(self.send("reflection", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MachineLearningPipelineState intermediatesHeapSize]
    def intermediates_heap_size : UInt64
      self.send("intermediatesHeapSize", UInt64)
    ensure
      Metal.keep_alive({self})
    end
  end

  class Metal4TileRenderPipelineDescriptor < Metal4PipelineDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4TileRenderPipelineDescriptor"), owned: true)
    end

    # -[MTL4TileRenderPipelineDescriptor reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4TileRenderPipelineDescriptor tileFunctionDescriptor]
    def tile_function_descriptor : Metal4FunctionDescriptor | Nil
      Metal4FunctionDescriptor.from_native(self.send("tileFunctionDescriptor", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4TileRenderPipelineDescriptor setTileFunctionDescriptor:]
    def tile_function_descriptor=(tile_function_descriptor : Metal4FunctionDescriptor | Nil) : Nil
      self.send("setTileFunctionDescriptor:", Void, (tile_function_descriptor ? tile_function_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, tile_function_descriptor})
    end

    # -[MTL4TileRenderPipelineDescriptor rasterSampleCount]
    def raster_sample_count : UInt64
      self.send("rasterSampleCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4TileRenderPipelineDescriptor setRasterSampleCount:]
    def raster_sample_count=(raster_sample_count : UInt64) : Nil
      self.send("setRasterSampleCount:", Void, raster_sample_count)
    ensure
      Metal.keep_alive({self, raster_sample_count})
    end

    # -[MTL4TileRenderPipelineDescriptor colorAttachments]
    def color_attachments : TileRenderPipelineColorAttachmentDescriptorArray
      TileRenderPipelineColorAttachmentDescriptorArray.from_native(self.send("colorAttachments", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4TileRenderPipelineDescriptor threadgroupSizeMatchesTileSize]
    def threadgroup_size_matches_tile_size : Bool
      self.send("threadgroupSizeMatchesTileSize", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4TileRenderPipelineDescriptor setThreadgroupSizeMatchesTileSize:]
    def threadgroup_size_matches_tile_size=(threadgroup_size_matches_tile_size : Bool) : Nil
      self.send("setThreadgroupSizeMatchesTileSize:", Void, threadgroup_size_matches_tile_size)
    ensure
      Metal.keep_alive({self, threadgroup_size_matches_tile_size})
    end

    # -[MTL4TileRenderPipelineDescriptor maxTotalThreadsPerThreadgroup]
    def max_total_threads_per_threadgroup : UInt64
      self.send("maxTotalThreadsPerThreadgroup", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4TileRenderPipelineDescriptor setMaxTotalThreadsPerThreadgroup:]
    def max_total_threads_per_threadgroup=(max_total_threads_per_threadgroup : UInt64) : Nil
      self.send("setMaxTotalThreadsPerThreadgroup:", Void, max_total_threads_per_threadgroup)
    ensure
      Metal.keep_alive({self, max_total_threads_per_threadgroup})
    end

    # -[MTL4TileRenderPipelineDescriptor requiredThreadsPerThreadgroup]
    def required_threads_per_threadgroup : LibMetal::Size
      self.send("requiredThreadsPerThreadgroup", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4TileRenderPipelineDescriptor setRequiredThreadsPerThreadgroup:]
    def required_threads_per_threadgroup=(required_threads_per_threadgroup : LibMetal::Size) : Nil
      self.send("setRequiredThreadsPerThreadgroup:", Void, required_threads_per_threadgroup)
    ensure
      Metal.keep_alive({self, required_threads_per_threadgroup})
    end

    # -[MTL4TileRenderPipelineDescriptor staticLinkingDescriptor]
    def static_linking_descriptor : Metal4StaticLinkingDescriptor
      Metal4StaticLinkingDescriptor.from_native(self.send("staticLinkingDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4TileRenderPipelineDescriptor setStaticLinkingDescriptor:]
    def static_linking_descriptor=(static_linking_descriptor : Metal4StaticLinkingDescriptor | Nil) : Nil
      self.send("setStaticLinkingDescriptor:", Void, (static_linking_descriptor ? static_linking_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, static_linking_descriptor})
    end

    # -[MTL4TileRenderPipelineDescriptor supportBinaryLinking]
    def support_binary_linking : Bool
      self.send("supportBinaryLinking", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4TileRenderPipelineDescriptor setSupportBinaryLinking:]
    def support_binary_linking=(support_binary_linking : Bool) : Nil
      self.send("setSupportBinaryLinking:", Void, support_binary_linking)
    ensure
      Metal.keep_alive({self, support_binary_linking})
    end
  end

  class Metal4MeshRenderPipelineDescriptor < Metal4PipelineDescriptor
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4MeshRenderPipelineDescriptor"), owned: true)
    end

    # -[MTL4MeshRenderPipelineDescriptor reset]
    def reset : Nil
      self.send("reset", Void)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor objectFunctionDescriptor]
    def object_function_descriptor : Metal4FunctionDescriptor | Nil
      Metal4FunctionDescriptor.from_native(self.send("objectFunctionDescriptor", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setObjectFunctionDescriptor:]
    def object_function_descriptor=(object_function_descriptor : Metal4FunctionDescriptor | Nil) : Nil
      self.send("setObjectFunctionDescriptor:", Void, (object_function_descriptor ? object_function_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, object_function_descriptor})
    end

    # -[MTL4MeshRenderPipelineDescriptor meshFunctionDescriptor]
    def mesh_function_descriptor : Metal4FunctionDescriptor | Nil
      Metal4FunctionDescriptor.from_native(self.send("meshFunctionDescriptor", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setMeshFunctionDescriptor:]
    def mesh_function_descriptor=(mesh_function_descriptor : Metal4FunctionDescriptor | Nil) : Nil
      self.send("setMeshFunctionDescriptor:", Void, (mesh_function_descriptor ? mesh_function_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, mesh_function_descriptor})
    end

    # -[MTL4MeshRenderPipelineDescriptor fragmentFunctionDescriptor]
    def fragment_function_descriptor : Metal4FunctionDescriptor | Nil
      Metal4FunctionDescriptor.from_native(self.send("fragmentFunctionDescriptor", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setFragmentFunctionDescriptor:]
    def fragment_function_descriptor=(fragment_function_descriptor : Metal4FunctionDescriptor | Nil) : Nil
      self.send("setFragmentFunctionDescriptor:", Void, (fragment_function_descriptor ? fragment_function_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, fragment_function_descriptor})
    end

    # -[MTL4MeshRenderPipelineDescriptor maxTotalThreadsPerObjectThreadgroup]
    def max_total_threads_per_object_threadgroup : UInt64
      self.send("maxTotalThreadsPerObjectThreadgroup", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setMaxTotalThreadsPerObjectThreadgroup:]
    def max_total_threads_per_object_threadgroup=(max_total_threads_per_object_threadgroup : UInt64) : Nil
      self.send("setMaxTotalThreadsPerObjectThreadgroup:", Void, max_total_threads_per_object_threadgroup)
    ensure
      Metal.keep_alive({self, max_total_threads_per_object_threadgroup})
    end

    # -[MTL4MeshRenderPipelineDescriptor maxTotalThreadsPerMeshThreadgroup]
    def max_total_threads_per_mesh_threadgroup : UInt64
      self.send("maxTotalThreadsPerMeshThreadgroup", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setMaxTotalThreadsPerMeshThreadgroup:]
    def max_total_threads_per_mesh_threadgroup=(max_total_threads_per_mesh_threadgroup : UInt64) : Nil
      self.send("setMaxTotalThreadsPerMeshThreadgroup:", Void, max_total_threads_per_mesh_threadgroup)
    ensure
      Metal.keep_alive({self, max_total_threads_per_mesh_threadgroup})
    end

    # -[MTL4MeshRenderPipelineDescriptor requiredThreadsPerObjectThreadgroup]
    def required_threads_per_object_threadgroup : LibMetal::Size
      self.send("requiredThreadsPerObjectThreadgroup", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setRequiredThreadsPerObjectThreadgroup:]
    def required_threads_per_object_threadgroup=(required_threads_per_object_threadgroup : LibMetal::Size) : Nil
      self.send("setRequiredThreadsPerObjectThreadgroup:", Void, required_threads_per_object_threadgroup)
    ensure
      Metal.keep_alive({self, required_threads_per_object_threadgroup})
    end

    # -[MTL4MeshRenderPipelineDescriptor requiredThreadsPerMeshThreadgroup]
    def required_threads_per_mesh_threadgroup : LibMetal::Size
      self.send("requiredThreadsPerMeshThreadgroup", LibMetal::Size)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setRequiredThreadsPerMeshThreadgroup:]
    def required_threads_per_mesh_threadgroup=(required_threads_per_mesh_threadgroup : LibMetal::Size) : Nil
      self.send("setRequiredThreadsPerMeshThreadgroup:", Void, required_threads_per_mesh_threadgroup)
    ensure
      Metal.keep_alive({self, required_threads_per_mesh_threadgroup})
    end

    # -[MTL4MeshRenderPipelineDescriptor objectThreadgroupSizeIsMultipleOfThreadExecutionWidth]
    def object_threadgroup_size_is_multiple_of_thread_execution_width : Bool
      self.send("objectThreadgroupSizeIsMultipleOfThreadExecutionWidth", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setObjectThreadgroupSizeIsMultipleOfThreadExecutionWidth:]
    def object_threadgroup_size_is_multiple_of_thread_execution_width=(object_threadgroup_size_is_multiple_of_thread_execution_width : Bool) : Nil
      self.send("setObjectThreadgroupSizeIsMultipleOfThreadExecutionWidth:", Void, object_threadgroup_size_is_multiple_of_thread_execution_width)
    ensure
      Metal.keep_alive({self, object_threadgroup_size_is_multiple_of_thread_execution_width})
    end

    # -[MTL4MeshRenderPipelineDescriptor meshThreadgroupSizeIsMultipleOfThreadExecutionWidth]
    def mesh_threadgroup_size_is_multiple_of_thread_execution_width : Bool
      self.send("meshThreadgroupSizeIsMultipleOfThreadExecutionWidth", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setMeshThreadgroupSizeIsMultipleOfThreadExecutionWidth:]
    def mesh_threadgroup_size_is_multiple_of_thread_execution_width=(mesh_threadgroup_size_is_multiple_of_thread_execution_width : Bool) : Nil
      self.send("setMeshThreadgroupSizeIsMultipleOfThreadExecutionWidth:", Void, mesh_threadgroup_size_is_multiple_of_thread_execution_width)
    ensure
      Metal.keep_alive({self, mesh_threadgroup_size_is_multiple_of_thread_execution_width})
    end

    # -[MTL4MeshRenderPipelineDescriptor payloadMemoryLength]
    def payload_memory_length : UInt64
      self.send("payloadMemoryLength", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setPayloadMemoryLength:]
    def payload_memory_length=(payload_memory_length : UInt64) : Nil
      self.send("setPayloadMemoryLength:", Void, payload_memory_length)
    ensure
      Metal.keep_alive({self, payload_memory_length})
    end

    # -[MTL4MeshRenderPipelineDescriptor maxTotalThreadgroupsPerMeshGrid]
    def max_total_threadgroups_per_mesh_grid : UInt64
      self.send("maxTotalThreadgroupsPerMeshGrid", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setMaxTotalThreadgroupsPerMeshGrid:]
    def max_total_threadgroups_per_mesh_grid=(max_total_threadgroups_per_mesh_grid : UInt64) : Nil
      self.send("setMaxTotalThreadgroupsPerMeshGrid:", Void, max_total_threadgroups_per_mesh_grid)
    ensure
      Metal.keep_alive({self, max_total_threadgroups_per_mesh_grid})
    end

    # -[MTL4MeshRenderPipelineDescriptor rasterSampleCount]
    def raster_sample_count : UInt64
      self.send("rasterSampleCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setRasterSampleCount:]
    def raster_sample_count=(raster_sample_count : UInt64) : Nil
      self.send("setRasterSampleCount:", Void, raster_sample_count)
    ensure
      Metal.keep_alive({self, raster_sample_count})
    end

    # -[MTL4MeshRenderPipelineDescriptor alphaToCoverageState]
    def alpha_to_coverage_state : Metal4AlphaToCoverageState
      Metal4AlphaToCoverageState.new(self.send("alphaToCoverageState", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setAlphaToCoverageState:]
    def alpha_to_coverage_state=(alpha_to_coverage_state : Metal4AlphaToCoverageState) : Nil
      self.send("setAlphaToCoverageState:", Void, alpha_to_coverage_state.value)
    ensure
      Metal.keep_alive({self, alpha_to_coverage_state})
    end

    # -[MTL4MeshRenderPipelineDescriptor alphaToOneState]
    def alpha_to_one_state : Metal4AlphaToOneState
      Metal4AlphaToOneState.new(self.send("alphaToOneState", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setAlphaToOneState:]
    def alpha_to_one_state=(alpha_to_one_state : Metal4AlphaToOneState) : Nil
      self.send("setAlphaToOneState:", Void, alpha_to_one_state.value)
    ensure
      Metal.keep_alive({self, alpha_to_one_state})
    end

    # -[MTL4MeshRenderPipelineDescriptor isRasterizationEnabled]
    def rasterization_enabled : Bool
      self.send("isRasterizationEnabled", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setRasterizationEnabled:]
    def rasterization_enabled=(rasterization_enabled : Bool) : Nil
      self.send("setRasterizationEnabled:", Void, rasterization_enabled)
    ensure
      Metal.keep_alive({self, rasterization_enabled})
    end

    # -[MTL4MeshRenderPipelineDescriptor maxVertexAmplificationCount]
    def max_vertex_amplification_count : UInt64
      self.send("maxVertexAmplificationCount", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setMaxVertexAmplificationCount:]
    def max_vertex_amplification_count=(max_vertex_amplification_count : UInt64) : Nil
      self.send("setMaxVertexAmplificationCount:", Void, max_vertex_amplification_count)
    ensure
      Metal.keep_alive({self, max_vertex_amplification_count})
    end

    # -[MTL4MeshRenderPipelineDescriptor colorAttachments]
    def color_attachments : Metal4RenderPipelineColorAttachmentDescriptorArray
      Metal4RenderPipelineColorAttachmentDescriptorArray.from_native(self.send("colorAttachments", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor objectStaticLinkingDescriptor]
    def object_static_linking_descriptor : Metal4StaticLinkingDescriptor
      Metal4StaticLinkingDescriptor.from_native(self.send("objectStaticLinkingDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setObjectStaticLinkingDescriptor:]
    def object_static_linking_descriptor=(object_static_linking_descriptor : Metal4StaticLinkingDescriptor | Nil) : Nil
      self.send("setObjectStaticLinkingDescriptor:", Void, (object_static_linking_descriptor ? object_static_linking_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, object_static_linking_descriptor})
    end

    # -[MTL4MeshRenderPipelineDescriptor meshStaticLinkingDescriptor]
    def mesh_static_linking_descriptor : Metal4StaticLinkingDescriptor
      Metal4StaticLinkingDescriptor.from_native(self.send("meshStaticLinkingDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setMeshStaticLinkingDescriptor:]
    def mesh_static_linking_descriptor=(mesh_static_linking_descriptor : Metal4StaticLinkingDescriptor | Nil) : Nil
      self.send("setMeshStaticLinkingDescriptor:", Void, (mesh_static_linking_descriptor ? mesh_static_linking_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, mesh_static_linking_descriptor})
    end

    # -[MTL4MeshRenderPipelineDescriptor fragmentStaticLinkingDescriptor]
    def fragment_static_linking_descriptor : Metal4StaticLinkingDescriptor
      Metal4StaticLinkingDescriptor.from_native(self.send("fragmentStaticLinkingDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setFragmentStaticLinkingDescriptor:]
    def fragment_static_linking_descriptor=(fragment_static_linking_descriptor : Metal4StaticLinkingDescriptor | Nil) : Nil
      self.send("setFragmentStaticLinkingDescriptor:", Void, (fragment_static_linking_descriptor ? fragment_static_linking_descriptor.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, fragment_static_linking_descriptor})
    end

    # -[MTL4MeshRenderPipelineDescriptor supportObjectBinaryLinking]
    def support_object_binary_linking : Bool
      self.send("supportObjectBinaryLinking", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setSupportObjectBinaryLinking:]
    def support_object_binary_linking=(support_object_binary_linking : Bool) : Nil
      self.send("setSupportObjectBinaryLinking:", Void, support_object_binary_linking)
    ensure
      Metal.keep_alive({self, support_object_binary_linking})
    end

    # -[MTL4MeshRenderPipelineDescriptor supportMeshBinaryLinking]
    def support_mesh_binary_linking : Bool
      self.send("supportMeshBinaryLinking", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setSupportMeshBinaryLinking:]
    def support_mesh_binary_linking=(support_mesh_binary_linking : Bool) : Nil
      self.send("setSupportMeshBinaryLinking:", Void, support_mesh_binary_linking)
    ensure
      Metal.keep_alive({self, support_mesh_binary_linking})
    end

    # -[MTL4MeshRenderPipelineDescriptor supportFragmentBinaryLinking]
    def support_fragment_binary_linking : Bool
      self.send("supportFragmentBinaryLinking", Bool)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setSupportFragmentBinaryLinking:]
    def support_fragment_binary_linking=(support_fragment_binary_linking : Bool) : Nil
      self.send("setSupportFragmentBinaryLinking:", Void, support_fragment_binary_linking)
    ensure
      Metal.keep_alive({self, support_fragment_binary_linking})
    end

    # -[MTL4MeshRenderPipelineDescriptor colorAttachmentMappingState]
    def color_attachment_mapping_state : Metal4LogicalToPhysicalColorAttachmentMappingState
      Metal4LogicalToPhysicalColorAttachmentMappingState.new(self.send("colorAttachmentMappingState", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setColorAttachmentMappingState:]
    def color_attachment_mapping_state=(color_attachment_mapping_state : Metal4LogicalToPhysicalColorAttachmentMappingState) : Nil
      self.send("setColorAttachmentMappingState:", Void, color_attachment_mapping_state.value)
    ensure
      Metal.keep_alive({self, color_attachment_mapping_state})
    end

    # -[MTL4MeshRenderPipelineDescriptor supportIndirectCommandBuffers]
    def support_indirect_command_buffers : Metal4IndirectCommandBufferSupportState
      Metal4IndirectCommandBufferSupportState.new(self.send("supportIndirectCommandBuffers", Int64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4MeshRenderPipelineDescriptor setSupportIndirectCommandBuffers:]
    def support_indirect_command_buffers=(support_indirect_command_buffers : Metal4IndirectCommandBufferSupportState) : Nil
      self.send("setSupportIndirectCommandBuffers:", Void, support_indirect_command_buffers.value)
    ensure
      Metal.keep_alive({self, support_indirect_command_buffers})
    end
  end

  class Metal4PipelineDataSetSerializerDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4PipelineDataSetSerializerDescriptor"), owned: true)
    end

    # -[MTL4PipelineDataSetSerializerDescriptor configuration]
    def configuration : Metal4PipelineDataSetSerializerConfiguration
      Metal4PipelineDataSetSerializerConfiguration.new(self.send("configuration", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4PipelineDataSetSerializerDescriptor setConfiguration:]
    def configuration=(configuration : Metal4PipelineDataSetSerializerConfiguration) : Nil
      self.send("setConfiguration:", Void, configuration.value)
    ensure
      Metal.keep_alive({self, configuration})
    end
  end

  class Metal4PipelineDataSetSerializer < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTL4PipelineDataSetSerializer serializeAsArchiveAndFlushToURL:error:]
    def serialize_as_archive_and_flush_to_url_error(url : URL, error : ObjectPointer(NativeError)) : Bool
      self.send("serializeAsArchiveAndFlushToURL:error:", Bool, url.to_unsafe, error.to_unsafe)
    ensure
      Metal.keep_alive({self, url, error})
    end

    # -[MTL4PipelineDataSetSerializer serializeAsPipelinesScriptWithError:]
    def serialize_as_pipelines_script_with_error(error : ObjectPointer(NativeError)) : NativeData | Nil
      NativeData.from_native(self.send("serializeAsPipelinesScriptWithError:", Pointer(Void), error.to_unsafe), owned: false)
    ensure
      Metal.keep_alive({self, error})
    end
  end

  class Metal4Archive < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    # -[MTL4Archive newComputePipelineStateWithDescriptor:error:]
    def new_compute_pipeline_state_with_descriptor_error(descriptor : Metal4ComputePipelineDescriptor, error : ObjectPointer(NativeError)) : ComputePipelineState | Nil
      ComputePipelineState.from_native(self.send("newComputePipelineStateWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTL4Archive newComputePipelineStateWithDescriptor:dynamicLinkingDescriptor:error:]
    def new_compute_pipeline_state_with_descriptor_dynamic_linking_descriptor_error(descriptor : Metal4ComputePipelineDescriptor, dynamic_linking_descriptor : Metal4PipelineStageDynamicLinkingDescriptor, error : ObjectPointer(NativeError)) : ComputePipelineState | Nil
      ComputePipelineState.from_native(self.send("newComputePipelineStateWithDescriptor:dynamicLinkingDescriptor:error:", Pointer(Void), descriptor.to_unsafe, dynamic_linking_descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, dynamic_linking_descriptor, error})
    end

    # -[MTL4Archive newRenderPipelineStateWithDescriptor:error:]
    def new_render_pipeline_state_with_descriptor_error(descriptor : Metal4PipelineDescriptor, error : ObjectPointer(NativeError)) : RenderPipelineState | Nil
      RenderPipelineState.from_native(self.send("newRenderPipelineStateWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTL4Archive newRenderPipelineStateWithDescriptor:dynamicLinkingDescriptor:error:]
    def new_render_pipeline_state_with_descriptor_dynamic_linking_descriptor_error(descriptor : Metal4PipelineDescriptor, dynamic_linking_descriptor : Metal4RenderPipelineDynamicLinkingDescriptor, error : ObjectPointer(NativeError)) : RenderPipelineState | Nil
      RenderPipelineState.from_native(self.send("newRenderPipelineStateWithDescriptor:dynamicLinkingDescriptor:error:", Pointer(Void), descriptor.to_unsafe, dynamic_linking_descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, dynamic_linking_descriptor, error})
    end

    # -[MTL4Archive newBinaryFunctionWithDescriptor:error:]
    def new_binary_function_with_descriptor_error(descriptor : Metal4BinaryFunctionDescriptor, error : ObjectPointer(NativeError)) : Metal4BinaryFunction | Nil
      Metal4BinaryFunction.from_native(self.send("newBinaryFunctionWithDescriptor:error:", Pointer(Void), descriptor.to_unsafe, error.to_unsafe), owned: true)
    ensure
      Metal.keep_alive({self, descriptor, error})
    end

    # -[MTL4Archive label]
    def label : String | Nil
      Object.read_string(self.send("label", Pointer(Void)))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4Archive setLabel:]
    def label=(label : String | Nil) : Nil
      self.send("setLabel:", Void, Object.string_handle(label))
    ensure
      Metal.keep_alive({self, label})
    end
  end

  class Metal4BinaryFunctionDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4BinaryFunctionDescriptor"), owned: true)
    end

    # -[MTL4BinaryFunctionDescriptor name]
    def name : String
      Object.read_string(self.send("name", Pointer(Void))).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4BinaryFunctionDescriptor setName:]
    def name=(name : String) : Nil
      self.send("setName:", Void, Object.string_handle(name))
    ensure
      Metal.keep_alive({self, name})
    end

    # -[MTL4BinaryFunctionDescriptor functionDescriptor]
    def function_descriptor : Metal4FunctionDescriptor
      Metal4FunctionDescriptor.from_native(self.send("functionDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4BinaryFunctionDescriptor setFunctionDescriptor:]
    def function_descriptor=(function_descriptor : Metal4FunctionDescriptor) : Nil
      self.send("setFunctionDescriptor:", Void, function_descriptor.to_unsafe)
    ensure
      Metal.keep_alive({self, function_descriptor})
    end

    # -[MTL4BinaryFunctionDescriptor options]
    def options : Metal4BinaryFunctionOptions
      Metal4BinaryFunctionOptions.new(self.send("options", UInt64))
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4BinaryFunctionDescriptor setOptions:]
    def options=(options : Metal4BinaryFunctionOptions) : Nil
      self.send("setOptions:", Void, options.value)
    ensure
      Metal.keep_alive({self, options})
    end
  end

  class Metal4StaticLinkingDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4StaticLinkingDescriptor"), owned: true)
    end

    # -[MTL4StaticLinkingDescriptor functionDescriptors]
    def function_descriptors : NativeArray(Metal4FunctionDescriptor) | Nil
      NativeArray(Metal4FunctionDescriptor).from_native(self.send("functionDescriptors", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4StaticLinkingDescriptor setFunctionDescriptors:]
    def function_descriptors=(function_descriptors : NativeArray(Metal4FunctionDescriptor) | Nil) : Nil
      self.send("setFunctionDescriptors:", Void, (function_descriptors ? function_descriptors.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, function_descriptors})
    end

    # -[MTL4StaticLinkingDescriptor privateFunctionDescriptors]
    def private_function_descriptors : NativeArray(Metal4FunctionDescriptor) | Nil
      NativeArray(Metal4FunctionDescriptor).from_native(self.send("privateFunctionDescriptors", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4StaticLinkingDescriptor setPrivateFunctionDescriptors:]
    def private_function_descriptors=(private_function_descriptors : NativeArray(Metal4FunctionDescriptor) | Nil) : Nil
      self.send("setPrivateFunctionDescriptors:", Void, (private_function_descriptors ? private_function_descriptors.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, private_function_descriptors})
    end

    # -[MTL4StaticLinkingDescriptor groups]
    def groups : NativeDictionary(String, NativeArray(Metal4FunctionDescriptor)) | Nil
      NativeDictionary(String, NativeArray(Metal4FunctionDescriptor)).from_native(self.send("groups", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4StaticLinkingDescriptor setGroups:]
    def groups=(groups : NativeDictionary(String, NativeArray(Metal4FunctionDescriptor)) | Nil) : Nil
      self.send("setGroups:", Void, (groups ? groups.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, groups})
    end
  end

  class Metal4PipelineStageDynamicLinkingDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4PipelineStageDynamicLinkingDescriptor"), owned: true)
    end

    # -[MTL4PipelineStageDynamicLinkingDescriptor maxCallStackDepth]
    def max_call_stack_depth : UInt64
      self.send("maxCallStackDepth", UInt64)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4PipelineStageDynamicLinkingDescriptor setMaxCallStackDepth:]
    def max_call_stack_depth=(max_call_stack_depth : UInt64) : Nil
      self.send("setMaxCallStackDepth:", Void, max_call_stack_depth)
    ensure
      Metal.keep_alive({self, max_call_stack_depth})
    end

    # -[MTL4PipelineStageDynamicLinkingDescriptor binaryLinkedFunctions]
    def binary_linked_functions : NativeArray(Metal4BinaryFunction) | Nil
      NativeArray(Metal4BinaryFunction).from_native(self.send("binaryLinkedFunctions", Pointer(Void)), owned: false)
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4PipelineStageDynamicLinkingDescriptor setBinaryLinkedFunctions:]
    def binary_linked_functions=(binary_linked_functions : NativeArray(Metal4BinaryFunction) | Nil) : Nil
      self.send("setBinaryLinkedFunctions:", Void, (binary_linked_functions ? binary_linked_functions.to_unsafe : Pointer(Void).null))
    ensure
      Metal.keep_alive({self, binary_linked_functions})
    end

    # -[MTL4PipelineStageDynamicLinkingDescriptor preloadedLibraries]
    def preloaded_libraries : NativeArray(DynamicLibrary)
      NativeArray(DynamicLibrary).from_native(self.send("preloadedLibraries", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4PipelineStageDynamicLinkingDescriptor setPreloadedLibraries:]
    def preloaded_libraries=(preloaded_libraries : NativeArray(DynamicLibrary)) : Nil
      self.send("setPreloadedLibraries:", Void, preloaded_libraries.to_unsafe)
    ensure
      Metal.keep_alive({self, preloaded_libraries})
    end
  end

  class Metal4RenderPipelineDynamicLinkingDescriptor < Object
    def initialize(handle : Void*, owned : Bool = false)
      super(handle, owned)
    end

    def initialize
      super(Object.alloc_init("MTL4RenderPipelineDynamicLinkingDescriptor"), owned: true)
    end

    # -[MTL4RenderPipelineDynamicLinkingDescriptor vertexLinkingDescriptor]
    def vertex_linking_descriptor : Metal4PipelineStageDynamicLinkingDescriptor
      Metal4PipelineStageDynamicLinkingDescriptor.from_native(self.send("vertexLinkingDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDynamicLinkingDescriptor fragmentLinkingDescriptor]
    def fragment_linking_descriptor : Metal4PipelineStageDynamicLinkingDescriptor
      Metal4PipelineStageDynamicLinkingDescriptor.from_native(self.send("fragmentLinkingDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDynamicLinkingDescriptor tileLinkingDescriptor]
    def tile_linking_descriptor : Metal4PipelineStageDynamicLinkingDescriptor
      Metal4PipelineStageDynamicLinkingDescriptor.from_native(self.send("tileLinkingDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDynamicLinkingDescriptor objectLinkingDescriptor]
    def object_linking_descriptor : Metal4PipelineStageDynamicLinkingDescriptor
      Metal4PipelineStageDynamicLinkingDescriptor.from_native(self.send("objectLinkingDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end

    # -[MTL4RenderPipelineDynamicLinkingDescriptor meshLinkingDescriptor]
    def mesh_linking_descriptor : Metal4PipelineStageDynamicLinkingDescriptor
      Metal4PipelineStageDynamicLinkingDescriptor.from_native(self.send("meshLinkingDescriptor", Pointer(Void)), owned: false).not_nil!
    ensure
      Metal.keep_alive({self})
    end
  end

  alias Coordinate2D = LibMetal::SamplePosition

  alias GPUAddress = UInt64

  alias ArgumentAccess = BindingAccess

  alias AutoreleasedRenderPipelineReflection = RenderPipelineReflection

  alias AutoreleasedComputePipelineReflection = ComputePipelineReflection

  alias NewLibraryCompletionHandler = Block1

  alias NewRenderPipelineStateCompletionHandler = Block4

  alias NewRenderPipelineStateWithReflectionCompletionHandler = Block8

  alias NewComputePipelineStateCompletionHandler = Block3

  alias NewComputePipelineStateWithReflectionCompletionHandler = Block9

  alias NewDynamicLibraryCompletionHandler = Block2

  alias AutoreleasedArgument = Argument

  alias CommonCounter = String

  alias CommonCounterSet = String

  alias Metal4NewBinaryFunctionCompletionHandler = Block5

  alias Metal4NewMachineLearningPipelineStateCompletionHandler = Block6

  alias DeviceNotificationName = String

  alias DeviceNotificationHandler = Block16

  alias Timestamp = UInt64

  alias CommandBufferHandler = Block10

  alias DrawablePresentedHandler = Block11

  alias SharedEventNotificationBlock = Block12

  alias Metal4CommitFeedbackHandler = Block13

  alias IOCommandBufferHandler = Block15

  alias IOCompressionContext = Pointer(Void)

  class Block0 < NativeBlock
    # void (^ )(id<MTLFunction> , NSError * )
    def call(arg0 : Function, arg1 : NativeError) : Nil
      entry = Proc(Pointer(Void), Pointer(Void), Pointer(Void), Nil).new(invoke_address, Pointer(Void).null)
      entry.call(to_unsafe, arg0.to_unsafe, arg1.to_unsafe)
    end
  end

  class Block1 < NativeBlock
    # void (^)(id<MTLLibrary> , NSError * )
    def call(arg0 : Library, arg1 : NativeError) : Nil
      entry = Proc(Pointer(Void), Pointer(Void), Pointer(Void), Nil).new(invoke_address, Pointer(Void).null)
      entry.call(to_unsafe, arg0.to_unsafe, arg1.to_unsafe)
    end
  end

  class Block2 < NativeBlock
    # void (^)(id<MTLDynamicLibrary> , NSError * )
    def call(arg0 : DynamicLibrary, arg1 : NativeError) : Nil
      entry = Proc(Pointer(Void), Pointer(Void), Pointer(Void), Nil).new(invoke_address, Pointer(Void).null)
      entry.call(to_unsafe, arg0.to_unsafe, arg1.to_unsafe)
    end
  end

  class Block3 < NativeBlock
    # void (^)(id<MTLComputePipelineState> , NSError * )
    def call(arg0 : ComputePipelineState, arg1 : NativeError) : Nil
      entry = Proc(Pointer(Void), Pointer(Void), Pointer(Void), Nil).new(invoke_address, Pointer(Void).null)
      entry.call(to_unsafe, arg0.to_unsafe, arg1.to_unsafe)
    end
  end

  class Block4 < NativeBlock
    # void (^)(id<MTLRenderPipelineState> , NSError * )
    def call(arg0 : RenderPipelineState, arg1 : NativeError) : Nil
      entry = Proc(Pointer(Void), Pointer(Void), Pointer(Void), Nil).new(invoke_address, Pointer(Void).null)
      entry.call(to_unsafe, arg0.to_unsafe, arg1.to_unsafe)
    end
  end

  class Block5 < NativeBlock
    # void (^)(id<MTL4BinaryFunction> , NSError * )
    def call(arg0 : Metal4BinaryFunction, arg1 : NativeError) : Nil
      entry = Proc(Pointer(Void), Pointer(Void), Pointer(Void), Nil).new(invoke_address, Pointer(Void).null)
      entry.call(to_unsafe, arg0.to_unsafe, arg1.to_unsafe)
    end
  end

  class Block6 < NativeBlock
    # void (^)(id<MTL4MachineLearningPipelineState> , NSError * )
    def call(arg0 : Metal4MachineLearningPipelineState, arg1 : NativeError) : Nil
      entry = Proc(Pointer(Void), Pointer(Void), Pointer(Void), Nil).new(invoke_address, Pointer(Void).null)
      entry.call(to_unsafe, arg0.to_unsafe, arg1.to_unsafe)
    end
  end

  class Block7 < NativeBlock
    # void (^ )(void * , NSUInteger)
    def call(arg0 : Pointer(Void), arg1 : UInt64) : Nil
      entry = Proc(Pointer(Void), Pointer(Void), UInt64, Nil).new(invoke_address, Pointer(Void).null)
      entry.call(to_unsafe, arg0, arg1)
    end
  end

  class Block8 < NativeBlock
    # void (^)(id<MTLRenderPipelineState> , MTLRenderPipelineReflection * , NSError * )
    def call(arg0 : RenderPipelineState, arg1 : RenderPipelineReflection, arg2 : NativeError) : Nil
      entry = Proc(Pointer(Void), Pointer(Void), Pointer(Void), Pointer(Void), Nil).new(invoke_address, Pointer(Void).null)
      entry.call(to_unsafe, arg0.to_unsafe, arg1.to_unsafe, arg2.to_unsafe)
    end
  end

  class Block9 < NativeBlock
    # void (^)(id<MTLComputePipelineState> , MTLComputePipelineReflection * , NSError * )
    def call(arg0 : ComputePipelineState, arg1 : ComputePipelineReflection, arg2 : NativeError) : Nil
      entry = Proc(Pointer(Void), Pointer(Void), Pointer(Void), Pointer(Void), Nil).new(invoke_address, Pointer(Void).null)
      entry.call(to_unsafe, arg0.to_unsafe, arg1.to_unsafe, arg2.to_unsafe)
    end
  end

  class Block10 < NativeBlock
    # void (^)(id<MTLCommandBuffer> )
    def call(arg0 : CommandBuffer) : Nil
      entry = Proc(Pointer(Void), Pointer(Void), Nil).new(invoke_address, Pointer(Void).null)
      entry.call(to_unsafe, arg0.to_unsafe)
    end
  end

  class Block11 < NativeBlock
    # void (^)(id<MTLDrawable> )
    def call(arg0 : Drawable) : Nil
      entry = Proc(Pointer(Void), Pointer(Void), Nil).new(invoke_address, Pointer(Void).null)
      entry.call(to_unsafe, arg0.to_unsafe)
    end
  end

  class Block12 < NativeBlock
    # void (^)(id<MTLSharedEvent> , uint64_t)
    def call(arg0 : SharedEvent, arg1 : UInt64) : Nil
      entry = Proc(Pointer(Void), Pointer(Void), UInt64, Nil).new(invoke_address, Pointer(Void).null)
      entry.call(to_unsafe, arg0.to_unsafe, arg1)
    end
  end

  class Block13 < NativeBlock
    # void (^)(id<MTL4CommitFeedback> )
    def call(arg0 : Metal4CommitFeedback) : Nil
      entry = Proc(Pointer(Void), Pointer(Void), Nil).new(invoke_address, Pointer(Void).null)
      entry.call(to_unsafe, arg0.to_unsafe)
    end
  end

  class Block14 < NativeBlock
    # void (^ )(NSString * , NSString * , MTLLogLevel, NSString * )
    def call(arg0 : String, arg1 : String, arg2 : LogLevel, arg3 : String) : Nil
      entry = Proc(Pointer(Void), Pointer(Void), Pointer(Void), Int64, Pointer(Void), Nil).new(invoke_address, Pointer(Void).null)
      entry.call(to_unsafe, Object.string_handle(arg0), Object.string_handle(arg1), arg2.value, Object.string_handle(arg3))
    end
  end

  class Block15 < NativeBlock
    # void (^)(id<MTLIOCommandBuffer> )
    def call(arg0 : IOCommandBuffer) : Nil
      entry = Proc(Pointer(Void), Pointer(Void), Nil).new(invoke_address, Pointer(Void).null)
      entry.call(to_unsafe, arg0.to_unsafe)
    end
  end

  class Block16 < NativeBlock
    # void (^)(id<MTLDevice> , MTLDeviceNotificationName )
    def call(arg0 : Device, arg1 : String) : Nil
      entry = Proc(Pointer(Void), Pointer(Void), Pointer(Void), Nil).new(invoke_address, Pointer(Void).null)
      entry.call(to_unsafe, arg0.to_unsafe, Object.string_handle(arg1))
    end
  end

  def self.tensor_domain : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLTensorDomain")
    raise "MTLTensorDomain is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.library_error_domain : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLLibraryErrorDomain")
    raise "MTLLibraryErrorDomain is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.common_counter_timestamp : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommonCounterTimestamp")
    raise "MTLCommonCounterTimestamp is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.common_counter_tessellation_input_patches : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommonCounterTessellationInputPatches")
    raise "MTLCommonCounterTessellationInputPatches is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.common_counter_vertex_invocations : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommonCounterVertexInvocations")
    raise "MTLCommonCounterVertexInvocations is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.common_counter_post_tessellation_vertex_invocations : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommonCounterPostTessellationVertexInvocations")
    raise "MTLCommonCounterPostTessellationVertexInvocations is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.common_counter_clipper_invocations : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommonCounterClipperInvocations")
    raise "MTLCommonCounterClipperInvocations is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.common_counter_clipper_primitives_out : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommonCounterClipperPrimitivesOut")
    raise "MTLCommonCounterClipperPrimitivesOut is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.common_counter_fragment_invocations : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommonCounterFragmentInvocations")
    raise "MTLCommonCounterFragmentInvocations is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.common_counter_fragments_passed : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommonCounterFragmentsPassed")
    raise "MTLCommonCounterFragmentsPassed is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.common_counter_compute_kernel_invocations : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommonCounterComputeKernelInvocations")
    raise "MTLCommonCounterComputeKernelInvocations is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.common_counter_total_cycles : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommonCounterTotalCycles")
    raise "MTLCommonCounterTotalCycles is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.common_counter_vertex_cycles : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommonCounterVertexCycles")
    raise "MTLCommonCounterVertexCycles is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.common_counter_tessellation_cycles : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommonCounterTessellationCycles")
    raise "MTLCommonCounterTessellationCycles is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.common_counter_post_tessellation_vertex_cycles : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommonCounterPostTessellationVertexCycles")
    raise "MTLCommonCounterPostTessellationVertexCycles is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.common_counter_fragment_cycles : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommonCounterFragmentCycles")
    raise "MTLCommonCounterFragmentCycles is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.common_counter_render_target_write_cycles : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommonCounterRenderTargetWriteCycles")
    raise "MTLCommonCounterRenderTargetWriteCycles is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.common_counter_set_timestamp : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommonCounterSetTimestamp")
    raise "MTLCommonCounterSetTimestamp is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.common_counter_set_stage_utilization : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommonCounterSetStageUtilization")
    raise "MTLCommonCounterSetStageUtilization is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.common_counter_set_statistic : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommonCounterSetStatistic")
    raise "MTLCommonCounterSetStatistic is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.counter_error_domain : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCounterErrorDomain")
    raise "MTLCounterErrorDomain is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.device_was_added_notification : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLDeviceWasAddedNotification")
    raise "MTLDeviceWasAddedNotification is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.device_removal_requested_notification : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLDeviceRemovalRequestedNotification")
    raise "MTLDeviceRemovalRequestedNotification is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.device_was_removed_notification : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLDeviceWasRemovedNotification")
    raise "MTLDeviceWasRemovedNotification is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.device_error_domain : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLDeviceErrorDomain")
    raise "MTLDeviceErrorDomain is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.command_buffer_error_domain : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommandBufferErrorDomain")
    raise "MTLCommandBufferErrorDomain is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.command_buffer_encoder_info_error_key : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCommandBufferEncoderInfoErrorKey")
    raise "MTLCommandBufferEncoderInfoErrorKey is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  BufferLayoutStrideDynamic = 18446744073709551615_u64

  AttributeStrideStatic = 18446744073709551615_u64

  def self.metal4_command_queue_error_domain : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTL4CommandQueueErrorDomain")
    raise "MTL4CommandQueueErrorDomain is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.capture_error_domain : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLCaptureErrorDomain")
    raise "MTLCaptureErrorDomain is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.dynamic_library_domain : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLDynamicLibraryDomain")
    raise "MTLDynamicLibraryDomain is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.log_state_error_domain : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLLogStateErrorDomain")
    raise "MTLLogStateErrorDomain is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.binary_archive_domain : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLBinaryArchiveDomain")
    raise "MTLBinaryArchiveDomain is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end

  def self.io_error_domain : String
    address = LibC.dlsym(Pointer(Void).new(-2_i64.unsafe_as(UInt64)), "MTLIOErrorDomain")
    raise "MTLIOErrorDomain is unavailable on this OS" if address.null?
    Object.read_string(address.as(Pointer(Void)*).value).not_nil!
  end
end
