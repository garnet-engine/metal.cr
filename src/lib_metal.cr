# Metal's C entry points and Objective-C runtime access. No rendering policy.
@[Link(framework: "Metal")]
@[Link(framework: "Foundation")]
@[Link("objc")]
lib LibMetal
  fun create_system_default_device = MTLCreateSystemDefaultDevice : Void*
  fun copy_all_devices = MTLCopyAllDevices : Void*
  fun get_class = objc_getClass(name : UInt8*) : Void*
  fun selector = sel_registerName(name : UInt8*) : Void*
  fun set_associated_object = objc_setAssociatedObject(object : Void*, key : Void*, value : Void*, policy : LibC::SizeT) : Void
  fun retain = objc_retain(object : Void*) : Void*
  fun release = objc_release(object : Void*)
  fun autorelease_pool_push = objc_autoreleasePoolPush : Void*
  fun autorelease_pool_pop = objc_autoreleasePoolPop(pool : Void*)
end

lib LibC
  fun dlsym(handle : Void*, symbol : UInt8*) : Void*
end

lib LibMetal
  fun block_copy = _Block_copy(block : Void*) : Void*
  fun block_release = _Block_release(block : Void*)
end

require "./metal/records"

lib LibMetal
  struct BlockLiteral
    isa : Void*
    flags : Int32
    reserved : Int32
    invoke : Void*
    descriptor : Void*
  end
end

lib LibMetal
  fun copy_all_devices_with_observer = MTLCopyAllDevicesWithObserver(observer : Void**, handler : Void*) : Void*
  fun remove_device_observer = MTLRemoveDeviceObserver(observer : Void*)
  fun io_compression_context_default_chunk_size = MTLIOCompressionContextDefaultChunkSize : LibC::SizeT
  fun io_create_compression_context = MTLIOCreateCompressionContext(path : UInt8*, method : Int64, chunk_size : LibC::SizeT) : Void*
  fun io_compression_context_append_data = MTLIOCompressionContextAppendData(context : Void*, data : Void*, size : LibC::SizeT)
  fun io_flush_and_destroy_compression_context = MTLIOFlushAndDestroyCompressionContext(context : Void*) : Int64
end
