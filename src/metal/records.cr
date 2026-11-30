# Generated native Metal records.
lib LibMetal
  struct Range
    location : UInt64
    length : UInt64
  end

  struct Origin
    x : UInt64
    y : UInt64
    z : UInt64
  end

  struct Size
    width : UInt64
    height : UInt64
    depth : UInt64
  end

  struct Region
    origin : LibMetal::Origin
    size : LibMetal::Size
  end

  struct SamplePosition
    x : Float32
    y : Float32
  end

  struct ResourceID
    _impl : UInt64
  end

  struct TextureSwizzleChannels
    red : UInt8
    green : UInt8
    blue : UInt8
    alpha : UInt8
  end

  struct CounterResultTimestamp
    timestamp : UInt64
  end

  struct CounterResultStageUtilization
    total_cycles : UInt64
    vertex_cycles : UInt64
    tessellation_cycles : UInt64
    post_tessellation_vertex_cycles : UInt64
    fragment_cycles : UInt64
    render_target_cycles : UInt64
  end

  struct CounterResultStatistic
    tessellation_input_patches : UInt64
    vertex_invocations : UInt64
    post_tessellation_vertex_invocations : UInt64
    clipper_invocations : UInt64
    clipper_primitives_out : UInt64
    fragment_invocations : UInt64
    fragments_passed : UInt64
    compute_kernel_invocations : UInt64
  end

  struct Metal4TimestampHeapEntry
    timestamp : UInt64
  end

  struct AccelerationStructureSizes
    acceleration_structure_size : UInt64
    build_scratch_buffer_size : UInt64
    refit_scratch_buffer_size : UInt64
  end

  struct SizeAndAlign
    size : UInt64
    align : UInt64
  end

  struct MapIndirectArguments
    region_origin_x : UInt32
    region_origin_y : UInt32
    region_origin_z : UInt32
    region_size_width : UInt32
    region_size_height : UInt32
    region_size_depth : UInt32
    mip_map_level : UInt32
    slice_id : UInt32
  end

  struct ClearColor
    red : Float64
    green : Float64
    blue : Float64
    alpha : Float64
  end

  struct DispatchThreadgroupsIndirectArguments
    threadgroups_per_grid : UInt32[3]
  end

  struct DispatchThreadsIndirectArguments
    threads_per_grid : UInt32[3]
    threads_per_threadgroup : UInt32[3]
  end

  struct StageInRegionIndirectArguments
    stage_in_origin : UInt32[3]
    stage_in_size : UInt32[3]
  end

  struct ScissorRect
    x : UInt64
    y : UInt64
    width : UInt64
    height : UInt64
  end

  struct Viewport
    origin_x : Float64
    origin_y : Float64
    width : Float64
    height : Float64
    znear : Float64
    zfar : Float64
  end

  struct DrawPrimitivesIndirectArguments
    vertex_count : UInt32
    instance_count : UInt32
    vertex_start : UInt32
    base_instance : UInt32
  end

  struct DrawIndexedPrimitivesIndirectArguments
    index_count : UInt32
    instance_count : UInt32
    index_start : UInt32
    base_vertex : Int32
    base_instance : UInt32
  end

  struct VertexAmplificationViewMapping
    viewport_array_index_offset : UInt32
    render_target_array_index_offset : UInt32
  end

  struct DrawPatchIndirectArguments
    patch_count : UInt32
    instance_count : UInt32
    patch_start : UInt32
    base_instance : UInt32
  end

  struct QuadTessellationFactorsHalf
    edge_tessellation_factor : UInt16[4]
    inside_tessellation_factor : UInt16[2]
  end

  struct TriangleTessellationFactorsHalf
    edge_tessellation_factor : UInt16[3]
    inside_tessellation_factor : UInt16
  end

  struct Metal4BufferRange
    buffer_address : UInt64
    length : UInt64
  end

  struct PackedFloat3
    x : Float32
    y : Float32
    z : Float32
  end

  struct PackedFloatQuaternion
    x : Float32
    y : Float32
    z : Float32
    w : Float32
  end

  struct PackedFloat4x3
    columns : LibMetal::PackedFloat3[4]
  end

  struct AxisAlignedBoundingBox
    min : LibMetal::PackedFloat3
    max : LibMetal::PackedFloat3
  end

  struct ComponentTransform
    scale : LibMetal::PackedFloat3
    shear : LibMetal::PackedFloat3
    pivot : LibMetal::PackedFloat3
    rotation : LibMetal::PackedFloatQuaternion
    translation : LibMetal::PackedFloat3
  end

  struct AccelerationStructureInstanceDescriptor
    transformation_matrix : LibMetal::PackedFloat4x3
    options : UInt32
    mask : UInt32
    intersection_function_table_offset : UInt32
    acceleration_structure_index : UInt32
  end

  struct AccelerationStructureUserIDInstanceDescriptor
    transformation_matrix : LibMetal::PackedFloat4x3
    options : UInt32
    mask : UInt32
    intersection_function_table_offset : UInt32
    acceleration_structure_index : UInt32
    user_id : UInt32
  end

  struct AccelerationStructureMotionInstanceDescriptor
    options : UInt32
    mask : UInt32
    intersection_function_table_offset : UInt32
    acceleration_structure_index : UInt32
    user_id : UInt32
    motion_transforms_start_index : UInt32
    motion_transforms_count : UInt32
    motion_start_border_mode : UInt32
    motion_end_border_mode : UInt32
    motion_start_time : Float32
    motion_end_time : Float32
  end

  struct IndirectAccelerationStructureInstanceDescriptor
    transformation_matrix : LibMetal::PackedFloat4x3
    options : UInt32
    mask : UInt32
    intersection_function_table_offset : UInt32
    user_id : UInt32
    acceleration_structure_id : LibMetal::ResourceID
  end

  struct IndirectAccelerationStructureMotionInstanceDescriptor
    options : UInt32
    mask : UInt32
    intersection_function_table_offset : UInt32
    user_id : UInt32
    acceleration_structure_id : LibMetal::ResourceID
    motion_transforms_start_index : UInt32
    motion_transforms_count : UInt32
    motion_start_border_mode : UInt32
    motion_end_border_mode : UInt32
    motion_start_time : Float32
    motion_end_time : Float32
  end

  struct Metal4UpdateSparseTextureMappingOperation
    mode : UInt64
    texture_region : LibMetal::Region
    texture_level : UInt64
    texture_slice : UInt64
    heap_offset : UInt64
  end

  struct Metal4CopySparseTextureMappingOperation
    source_region : LibMetal::Region
    source_level : UInt64
    source_slice : UInt64
    destination_origin : LibMetal::Origin
    destination_level : UInt64
    destination_slice : UInt64
  end

  struct Metal4UpdateSparseBufferMappingOperation
    mode : UInt64
    buffer_range : LibMetal::Range
    heap_offset : UInt64
  end

  struct Metal4CopySparseBufferMappingOperation
    source_range : LibMetal::Range
    destination_offset : UInt64
  end

  struct IndirectCommandBufferExecutionRange
    location : UInt32
    length : UInt32
  end

  struct IntersectionFunctionBufferArguments
    intersection_function_buffer : UInt64
    intersection_function_buffer_size : UInt64
    intersection_function_stride : UInt64
  end
end
