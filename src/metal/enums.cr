# Generated from Apple Metal SDK headers. Availability remains device/OS-specific.
module Metal
  enum ResourceUsage : UInt64
    Read = 1_u64
    Write = 2_u64
    Sample = 4_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum BarrierScope : UInt64
    Buffers = 1_u64
    Textures = 2_u64
    RenderTargets = 4_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum Stages : UInt64
    StageVertex = 1_u64
    StageFragment = 2_u64
    StageTile = 4_u64
    StageObject = 8_u64
    StageMesh = 16_u64
    StageResourceState = 67108864_u64
    StageDispatch = 134217728_u64
    StageBlit = 268435456_u64
    StageAccelerationStructure = 536870912_u64
    StageMachineLearning = 1073741824_u64
    StageAll = 9223372036854775807_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PurgeableState : UInt64
    KeepCurrent = 1_u64
    NonVolatile = 2_u64
    Volatile = 3_u64
    Empty = 4_u64
  end
  enum CPUCacheMode : UInt64
    DefaultCache = 0_u64
    WriteCombined = 1_u64
  end
  enum StorageMode : UInt64
    Shared = 0_u64
    Managed = 1_u64
    Private = 2_u64
    Memoryless = 3_u64
  end
  enum HazardTrackingMode : UInt64
    Default = 0_u64
    Untracked = 1_u64
    Tracked = 2_u64
  end
  enum ResourceOptions : UInt64
    CPUCacheModeDefaultCache = 0_u64
    CPUCacheModeWriteCombined = 1_u64
    StorageModeShared = 0_u64
    StorageModeManaged = 16_u64
    StorageModePrivate = 32_u64
    StorageModeMemoryless = 48_u64
    HazardTrackingModeDefault = 0_u64
    HazardTrackingModeUntracked = 256_u64
    HazardTrackingModeTracked = 512_u64
    OptionCPUCacheModeDefault = 0_u64
    OptionCPUCacheModeWriteCombined = 1_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum SparsePageSize : Int64
    Type16 = 101_i64
    Type64 = 102_i64
    Type256 = 103_i64
  end
  enum BufferSparseTier : Int64
    None = 0_i64
    Type1 = 1_i64
  end
  enum TextureSparseTier : Int64
    None = 0_i64
    Type1 = 1_i64
    Type2 = 2_i64
  end
  enum PixelFormat : UInt64
    Invalid = 0_u64
    A8Unorm = 1_u64
    R8Unorm = 10_u64
    R8Unorm_sRGB = 11_u64
    R8Snorm = 12_u64
    R8Uint = 13_u64
    R8Sint = 14_u64
    R16Unorm = 20_u64
    R16Snorm = 22_u64
    R16Uint = 23_u64
    R16Sint = 24_u64
    R16Float = 25_u64
    RG8Unorm = 30_u64
    RG8Unorm_sRGB = 31_u64
    RG8Snorm = 32_u64
    RG8Uint = 33_u64
    RG8Sint = 34_u64
    B5G6R5Unorm = 40_u64
    A1BGR5Unorm = 41_u64
    ABGR4Unorm = 42_u64
    BGR5A1Unorm = 43_u64
    R32Uint = 53_u64
    R32Sint = 54_u64
    R32Float = 55_u64
    RG16Unorm = 60_u64
    RG16Snorm = 62_u64
    RG16Uint = 63_u64
    RG16Sint = 64_u64
    RG16Float = 65_u64
    RGBA8Unorm = 70_u64
    RGBA8Unorm_sRGB = 71_u64
    RGBA8Snorm = 72_u64
    RGBA8Uint = 73_u64
    RGBA8Sint = 74_u64
    BGRA8Unorm = 80_u64
    BGRA8Unorm_sRGB = 81_u64
    RGB10A2Unorm = 90_u64
    RGB10A2Uint = 91_u64
    RG11B10Float = 92_u64
    RGB9E5Float = 93_u64
    BGR10A2Unorm = 94_u64
    BGR10_XR = 554_u64
    BGR10_XR_sRGB = 555_u64
    RG32Uint = 103_u64
    RG32Sint = 104_u64
    RG32Float = 105_u64
    RGBA16Unorm = 110_u64
    RGBA16Snorm = 112_u64
    RGBA16Uint = 113_u64
    RGBA16Sint = 114_u64
    RGBA16Float = 115_u64
    BGRA10_XR = 552_u64
    BGRA10_XR_sRGB = 553_u64
    RGBA32Uint = 123_u64
    RGBA32Sint = 124_u64
    RGBA32Float = 125_u64
    BC1_RGBA = 130_u64
    BC1_RGBA_sRGB = 131_u64
    BC2_RGBA = 132_u64
    BC2_RGBA_sRGB = 133_u64
    BC3_RGBA = 134_u64
    BC3_RGBA_sRGB = 135_u64
    BC4_RUnorm = 140_u64
    BC4_RSnorm = 141_u64
    BC5_RGUnorm = 142_u64
    BC5_RGSnorm = 143_u64
    BC6H_RGBFloat = 150_u64
    BC6H_RGBUfloat = 151_u64
    BC7_RGBAUnorm = 152_u64
    BC7_RGBAUnorm_sRGB = 153_u64
    PVRTC_RGB_2BPP = 160_u64
    PVRTC_RGB_2BPP_sRGB = 161_u64
    PVRTC_RGB_4BPP = 162_u64
    PVRTC_RGB_4BPP_sRGB = 163_u64
    PVRTC_RGBA_2BPP = 164_u64
    PVRTC_RGBA_2BPP_sRGB = 165_u64
    PVRTC_RGBA_4BPP = 166_u64
    PVRTC_RGBA_4BPP_sRGB = 167_u64
    EAC_R11Unorm = 170_u64
    EAC_R11Snorm = 172_u64
    EAC_RG11Unorm = 174_u64
    EAC_RG11Snorm = 176_u64
    EAC_RGBA8 = 178_u64
    EAC_RGBA8_sRGB = 179_u64
    ETC2_RGB8 = 180_u64
    ETC2_RGB8_sRGB = 181_u64
    ETC2_RGB8A1 = 182_u64
    ETC2_RGB8A1_sRGB = 183_u64
    ASTC_4x4_sRGB = 186_u64
    ASTC_5x4_sRGB = 187_u64
    ASTC_5x5_sRGB = 188_u64
    ASTC_6x5_sRGB = 189_u64
    ASTC_6x6_sRGB = 190_u64
    ASTC_8x5_sRGB = 192_u64
    ASTC_8x6_sRGB = 193_u64
    ASTC_8x8_sRGB = 194_u64
    ASTC_10x5_sRGB = 195_u64
    ASTC_10x6_sRGB = 196_u64
    ASTC_10x8_sRGB = 197_u64
    ASTC_10x10_sRGB = 198_u64
    ASTC_12x10_sRGB = 199_u64
    ASTC_12x12_sRGB = 200_u64
    ASTC_4x4_LDR = 204_u64
    ASTC_5x4_LDR = 205_u64
    ASTC_5x5_LDR = 206_u64
    ASTC_6x5_LDR = 207_u64
    ASTC_6x6_LDR = 208_u64
    ASTC_8x5_LDR = 210_u64
    ASTC_8x6_LDR = 211_u64
    ASTC_8x8_LDR = 212_u64
    ASTC_10x5_LDR = 213_u64
    ASTC_10x6_LDR = 214_u64
    ASTC_10x8_LDR = 215_u64
    ASTC_10x10_LDR = 216_u64
    ASTC_12x10_LDR = 217_u64
    ASTC_12x12_LDR = 218_u64
    ASTC_4x4_HDR = 222_u64
    ASTC_5x4_HDR = 223_u64
    ASTC_5x5_HDR = 224_u64
    ASTC_6x5_HDR = 225_u64
    ASTC_6x6_HDR = 226_u64
    ASTC_8x5_HDR = 228_u64
    ASTC_8x6_HDR = 229_u64
    ASTC_8x8_HDR = 230_u64
    ASTC_10x5_HDR = 231_u64
    ASTC_10x6_HDR = 232_u64
    ASTC_10x8_HDR = 233_u64
    ASTC_10x10_HDR = 234_u64
    ASTC_12x10_HDR = 235_u64
    ASTC_12x12_HDR = 236_u64
    GBGR422 = 240_u64
    BGRG422 = 241_u64
    Depth16Unorm = 250_u64
    Depth32Float = 252_u64
    Stencil8 = 253_u64
    Depth24Unorm_Stencil8 = 255_u64
    Depth32Float_Stencil8 = 260_u64
    X32_Stencil8 = 261_u64
    X24_Stencil8 = 262_u64
    Unspecialized = 263_u64
  end
  enum DataType : UInt64
    None = 0_u64
    Struct = 1_u64
    Array = 2_u64
    Float = 3_u64
    Float2 = 4_u64
    Float3 = 5_u64
    Float4 = 6_u64
    Float2x2 = 7_u64
    Float2x3 = 8_u64
    Float2x4 = 9_u64
    Float3x2 = 10_u64
    Float3x3 = 11_u64
    Float3x4 = 12_u64
    Float4x2 = 13_u64
    Float4x3 = 14_u64
    Float4x4 = 15_u64
    Half = 16_u64
    Half2 = 17_u64
    Half3 = 18_u64
    Half4 = 19_u64
    Half2x2 = 20_u64
    Half2x3 = 21_u64
    Half2x4 = 22_u64
    Half3x2 = 23_u64
    Half3x3 = 24_u64
    Half3x4 = 25_u64
    Half4x2 = 26_u64
    Half4x3 = 27_u64
    Half4x4 = 28_u64
    Int = 29_u64
    Int2 = 30_u64
    Int3 = 31_u64
    Int4 = 32_u64
    UInt = 33_u64
    UInt2 = 34_u64
    UInt3 = 35_u64
    UInt4 = 36_u64
    Short = 37_u64
    Short2 = 38_u64
    Short3 = 39_u64
    Short4 = 40_u64
    UShort = 41_u64
    UShort2 = 42_u64
    UShort3 = 43_u64
    UShort4 = 44_u64
    Char = 45_u64
    Char2 = 46_u64
    Char3 = 47_u64
    Char4 = 48_u64
    UChar = 49_u64
    UChar2 = 50_u64
    UChar3 = 51_u64
    UChar4 = 52_u64
    Bool = 53_u64
    Bool2 = 54_u64
    Bool3 = 55_u64
    Bool4 = 56_u64
    Texture = 58_u64
    Sampler = 59_u64
    Pointer = 60_u64
    R8Unorm = 62_u64
    R8Snorm = 63_u64
    R16Unorm = 64_u64
    R16Snorm = 65_u64
    RG8Unorm = 66_u64
    RG8Snorm = 67_u64
    RG16Unorm = 68_u64
    RG16Snorm = 69_u64
    RGBA8Unorm = 70_u64
    RGBA8Unorm_sRGB = 71_u64
    RGBA8Snorm = 72_u64
    RGBA16Unorm = 73_u64
    RGBA16Snorm = 74_u64
    RGB10A2Unorm = 75_u64
    RG11B10Float = 76_u64
    RGB9E5Float = 77_u64
    RenderPipeline = 78_u64
    ComputePipeline = 79_u64
    IndirectCommandBuffer = 80_u64
    Long = 81_u64
    Long2 = 82_u64
    Long3 = 83_u64
    Long4 = 84_u64
    ULong = 85_u64
    ULong2 = 86_u64
    ULong3 = 87_u64
    ULong4 = 88_u64
    VisibleFunctionTable = 115_u64
    IntersectionFunctionTable = 116_u64
    PrimitiveAccelerationStructure = 117_u64
    InstanceAccelerationStructure = 118_u64
    BFloat = 121_u64
    BFloat2 = 122_u64
    BFloat3 = 123_u64
    BFloat4 = 124_u64
    DepthStencilState = 139_u64
    Tensor = 140_u64
  end
  enum TensorDataType : Int64
    None = 0_i64
    Float32 = 3_i64
    Float16 = 16_i64
    BFloat16 = 121_i64
    Int8 = 45_i64
    UInt8 = 49_i64
    Int16 = 37_i64
    UInt16 = 41_i64
    Int32 = 29_i64
    UInt32 = 33_i64
    Int4 = 143_i64
    UInt4 = 144_i64
  end
  enum TensorError : Int64
    None = 0_i64
    InternalError = 1_i64
    InvalidDescriptor = 2_i64
  end
  enum TensorUsage : UInt64
    Compute = 1_u64
    Render = 2_u64
    MachineLearning = 4_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureType : UInt64
    Type1D = 0_u64
    Type1DArray = 1_u64
    Type2D = 2_u64
    Type2DArray = 3_u64
    Type2DMultisample = 4_u64
    Cube = 5_u64
    CubeArray = 6_u64
    Type3D = 7_u64
    Type2DMultisampleArray = 8_u64
    TextureBuffer = 9_u64
  end
  enum TextureSwizzle : UInt8
    Zero = 0_u8
    One = 1_u8
    Red = 2_u8
    Green = 3_u8
    Blue = 4_u8
    Alpha = 5_u8
  end
  enum TextureUsage : UInt64
    Unknown = 0_u64
    ShaderRead = 1_u64
    ShaderWrite = 2_u64
    RenderTarget = 4_u64
    PixelFormatView = 16_u64
    ShaderAtomic = 32_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum TextureCompressionType : Int64
    Lossless = 0_i64
    Lossy = 1_i64
  end
  enum IndexType : UInt64
    UInt16 = 0_u64
    UInt32 = 1_u64
  end
  enum BindingType : Int64
    Buffer = 0_i64
    ThreadgroupMemory = 1_i64
    Texture = 2_i64
    Sampler = 3_i64
    ImageblockData = 16_i64
    Imageblock = 17_i64
    VisibleFunctionTable = 24_i64
    PrimitiveAccelerationStructure = 25_i64
    InstanceAccelerationStructure = 26_i64
    IntersectionFunctionTable = 27_i64
    ObjectPayload = 34_i64
    Tensor = 37_i64
  end
  enum ArgumentType : UInt64
    Buffer = 0_u64
    ThreadgroupMemory = 1_u64
    Texture = 2_u64
    Sampler = 3_u64
    ImageblockData = 16_u64
    Imageblock = 17_u64
    VisibleFunctionTable = 24_u64
    PrimitiveAccelerationStructure = 25_u64
    InstanceAccelerationStructure = 26_u64
    IntersectionFunctionTable = 27_u64
  end
  enum BindingAccess : UInt64
    ReadOnly = 0_u64
    ReadWrite = 1_u64
    WriteOnly = 2_u64
    ArgumentAccessReadOnly = 0_u64
    ArgumentAccessReadWrite = 1_u64
    ArgumentAccessWriteOnly = 2_u64
  end
  enum FunctionOptions : UInt64
    FunctionOptionNone = 0_u64
    FunctionOptionCompileToBinary = 1_u64
    FunctionOptionStoreFunctionInMetalPipelinesScript = 2_u64
    FunctionOptionStoreFunctionInMetalScript = 2_u64
    FunctionOptionFailOnBinaryArchiveMiss = 4_u64
    FunctionOptionPipelineIndependent = 8_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PatchType : UInt64
    None = 0_u64
    Triangle = 1_u64
    Quad = 2_u64
  end
  enum FunctionType : UInt64
    Vertex = 1_u64
    Fragment = 2_u64
    Kernel = 3_u64
    Visible = 5_u64
    Intersection = 6_u64
    Mesh = 7_u64
    Object = 8_u64
  end
  enum LanguageVersion : UInt64
    Type1_0 = 65536_u64
    Type1_1 = 65537_u64
    Type1_2 = 65538_u64
    Type2_0 = 131072_u64
    Type2_1 = 131073_u64
    Type2_2 = 131074_u64
    Type2_3 = 131075_u64
    Type2_4 = 131076_u64
    Type3_0 = 196608_u64
    Type3_1 = 196609_u64
    Type3_2 = 196610_u64
    Type4_0 = 262144_u64
  end
  enum LibraryType : Int64
    Executable = 0_i64
    Dynamic = 1_i64
  end
  enum LibraryOptimizationLevel : Int64
    Default = 0_i64
    Size = 1_i64
  end
  enum CompileSymbolVisibility : Int64
    Default = 0_i64
    Hidden = 1_i64
  end
  enum MathMode : Int64
    Safe = 0_i64
    Relaxed = 1_i64
    Fast = 2_i64
  end
  enum MathFloatingPointFunctions : Int64
    Fast = 0_i64
    Precise = 1_i64
  end
  enum LibraryError : UInt64
    Unsupported = 1_u64
    Internal = 2_u64
    CompileFailure = 3_u64
    CompileWarning = 4_u64
    FunctionNotFound = 5_u64
    FileNotFound = 6_u64
  end
  enum CounterSampleBufferError : Int64
    OutOfMemory = 0_i64
    Invalid = 1_i64
    Internal = 2_i64
  end
  enum Metal4CompilerTaskStatus : Int64
    None = 0_i64
    Scheduled = 1_i64
    Compiling = 2_i64
    Finished = 3_i64
  end
  enum Metal4CounterHeapType : Int64
    Invalid = 0_i64
    Timestamp = 1_i64
  end
  enum Metal4TimestampGranularity : Int64
    Relaxed = 0_i64
    Precise = 1_i64
  end
  enum IOCompressionMethod : Int64
    Zlib = 0_i64
    LZFSE = 1_i64
    LZ4 = 2_i64
    LZMA = 3_i64
    LZBitmap = 4_i64
  end
  enum FeatureSet : UInt64
    Type_iOS_GPUFamily1_v1 = 0_u64
    Type_iOS_GPUFamily2_v1 = 1_u64
    Type_iOS_GPUFamily1_v2 = 2_u64
    Type_iOS_GPUFamily2_v2 = 3_u64
    Type_iOS_GPUFamily3_v1 = 4_u64
    Type_iOS_GPUFamily1_v3 = 5_u64
    Type_iOS_GPUFamily2_v3 = 6_u64
    Type_iOS_GPUFamily3_v2 = 7_u64
    Type_iOS_GPUFamily1_v4 = 8_u64
    Type_iOS_GPUFamily2_v4 = 9_u64
    Type_iOS_GPUFamily3_v3 = 10_u64
    Type_iOS_GPUFamily4_v1 = 11_u64
    Type_iOS_GPUFamily1_v5 = 12_u64
    Type_iOS_GPUFamily2_v5 = 13_u64
    Type_iOS_GPUFamily3_v4 = 14_u64
    Type_iOS_GPUFamily4_v2 = 15_u64
    Type_iOS_GPUFamily5_v1 = 16_u64
    Type_macOS_GPUFamily1_v1 = 10000_u64
    Type_OSX_GPUFamily1_v1 = 10000_u64
    Type_macOS_GPUFamily1_v2 = 10001_u64
    Type_OSX_GPUFamily1_v2 = 10001_u64
    Type_macOS_ReadWriteTextureTier2 = 10002_u64
    Type_OSX_ReadWriteTextureTier2 = 10002_u64
    Type_macOS_GPUFamily1_v3 = 10003_u64
    Type_macOS_GPUFamily1_v4 = 10004_u64
    Type_macOS_GPUFamily2_v1 = 10005_u64
    Type_tvOS_GPUFamily1_v1 = 30000_u64
    Type_TVOS_GPUFamily1_v1 = 30000_u64
    Type_tvOS_GPUFamily1_v2 = 30001_u64
    Type_tvOS_GPUFamily1_v3 = 30002_u64
    Type_tvOS_GPUFamily2_v1 = 30003_u64
    Type_tvOS_GPUFamily1_v4 = 30004_u64
    Type_tvOS_GPUFamily2_v2 = 30005_u64
  end
  enum GPUFamily : Int64
    Apple1 = 1001_i64
    Apple2 = 1002_i64
    Apple3 = 1003_i64
    Apple4 = 1004_i64
    Apple5 = 1005_i64
    Apple6 = 1006_i64
    Apple7 = 1007_i64
    Apple8 = 1008_i64
    Apple9 = 1009_i64
    Apple10 = 1010_i64
    Mac1 = 2001_i64
    Mac2 = 2002_i64
    Common1 = 3001_i64
    Common2 = 3002_i64
    Common3 = 3003_i64
    MacCatalyst1 = 4001_i64
    MacCatalyst2 = 4002_i64
    Metal3 = 5001_i64
    Metal4 = 5002_i64
  end
  enum DeviceLocation : UInt64
    BuiltIn = 0_u64
    Slot = 1_u64
    External = 2_u64
    Unspecified = 18446744073709551615_u64
  end
  enum PipelineOption : UInt64
    None = 0_u64
    ArgumentInfo = 1_u64
    BindingInfo = 1_u64
    BufferTypeInfo = 2_u64
    FailOnBinaryArchiveMiss = 4_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum ReadWriteTextureTier : UInt64
    None = 0_u64
    Type1 = 1_u64
    Type2 = 2_u64
  end
  enum ArgumentBuffersTier : UInt64
    Type1 = 0_u64
    Type2 = 1_u64
  end
  enum SparseTextureRegionAlignmentMode : UInt64
    Outward = 0_u64
    Inward = 1_u64
  end
  enum CounterSamplingPoint : UInt64
    AtStageBoundary = 0_u64
    AtDrawBoundary = 1_u64
    AtDispatchBoundary = 2_u64
    AtTileDispatchBoundary = 3_u64
    AtBlitBoundary = 4_u64
  end
  enum DeviceError : Int64
    None = 0_i64
    NotSupported = 1_i64
  end
  enum SparseTextureMappingMode : UInt64
    Map = 0_u64
    Unmap = 1_u64
  end
  enum LoadAction : UInt64
    DontCare = 0_u64
    Load = 1_u64
    Clear = 2_u64
  end
  enum StoreAction : UInt64
    DontCare = 0_u64
    Store = 1_u64
    MultisampleResolve = 2_u64
    StoreAndMultisampleResolve = 3_u64
    Unknown = 4_u64
    CustomSampleDepthStore = 5_u64
  end
  enum StoreActionOptions : UInt64
    StoreActionOptionNone = 0_u64
    StoreActionOptionCustomSamplePositions = 1_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum VisibilityResultType : Int64
    Reset = 0_i64
    Accumulate = 1_i64
  end
  enum MultisampleDepthResolveFilter : UInt64
    Sample0 = 0_u64
    Min = 1_u64
    Max = 2_u64
  end
  enum MultisampleStencilResolveFilter : UInt64
    Sample0 = 0_u64
    DepthResolvedSample = 1_u64
  end
  enum BlitOption : UInt64
    None = 0_u64
    DepthFromDepthStencil = 1_u64
    StencilFromDepthStencil = 2_u64
    RowLinearPVRTC = 4_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum CommandBufferStatus : UInt64
    NotEnqueued = 0_u64
    Enqueued = 1_u64
    Committed = 2_u64
    Scheduled = 3_u64
    Completed = 4_u64
    Error = 5_u64
  end
  enum CommandBufferError : UInt64
    None = 0_u64
    Internal = 1_u64
    Timeout = 2_u64
    PageFault = 3_u64
    Blacklisted = 4_u64
    AccessRevoked = 4_u64
    NotPermitted = 7_u64
    OutOfMemory = 8_u64
    InvalidResource = 9_u64
    Memoryless = 10_u64
    DeviceRemoved = 11_u64
    StackOverflow = 12_u64
  end
  enum CommandBufferErrorOption : UInt64
    None = 0_u64
    EncoderExecutionStatus = 1_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum CommandEncoderErrorState : Int64
    Unknown = 0_i64
    Completed = 1_i64
    Affected = 2_i64
    Pending = 3_i64
    Faulted = 4_i64
  end
  enum DispatchType : UInt64
    Serial = 0_u64
    Concurrent = 1_u64
  end
  enum CompareFunction : UInt64
    Never = 0_u64
    Less = 1_u64
    Equal = 2_u64
    LessEqual = 3_u64
    Greater = 4_u64
    NotEqual = 5_u64
    GreaterEqual = 6_u64
    Always = 7_u64
  end
  enum StencilOperation : UInt64
    Keep = 0_u64
    Zero = 1_u64
    Replace = 2_u64
    IncrementClamp = 3_u64
    DecrementClamp = 4_u64
    Invert = 5_u64
    IncrementWrap = 6_u64
    DecrementWrap = 7_u64
  end
  enum VertexFormat : UInt64
    Invalid = 0_u64
    UChar2 = 1_u64
    UChar3 = 2_u64
    UChar4 = 3_u64
    Char2 = 4_u64
    Char3 = 5_u64
    Char4 = 6_u64
    UChar2Normalized = 7_u64
    UChar3Normalized = 8_u64
    UChar4Normalized = 9_u64
    Char2Normalized = 10_u64
    Char3Normalized = 11_u64
    Char4Normalized = 12_u64
    UShort2 = 13_u64
    UShort3 = 14_u64
    UShort4 = 15_u64
    Short2 = 16_u64
    Short3 = 17_u64
    Short4 = 18_u64
    UShort2Normalized = 19_u64
    UShort3Normalized = 20_u64
    UShort4Normalized = 21_u64
    Short2Normalized = 22_u64
    Short3Normalized = 23_u64
    Short4Normalized = 24_u64
    Half2 = 25_u64
    Half3 = 26_u64
    Half4 = 27_u64
    Float = 28_u64
    Float2 = 29_u64
    Float3 = 30_u64
    Float4 = 31_u64
    Int = 32_u64
    Int2 = 33_u64
    Int3 = 34_u64
    Int4 = 35_u64
    UInt = 36_u64
    UInt2 = 37_u64
    UInt3 = 38_u64
    UInt4 = 39_u64
    Int1010102Normalized = 40_u64
    UInt1010102Normalized = 41_u64
    UChar4Normalized_BGRA = 42_u64
    UChar = 45_u64
    Char = 46_u64
    UCharNormalized = 47_u64
    CharNormalized = 48_u64
    UShort = 49_u64
    Short = 50_u64
    UShortNormalized = 51_u64
    ShortNormalized = 52_u64
    Half = 53_u64
    FloatRG11B10 = 54_u64
    FloatRGB9E5 = 55_u64
  end
  enum VertexStepFunction : UInt64
    Constant = 0_u64
    PerVertex = 1_u64
    PerInstance = 2_u64
    PerPatch = 3_u64
    PerPatchControlPoint = 4_u64
  end
  enum AttributeFormat : UInt64
    Invalid = 0_u64
    UChar2 = 1_u64
    UChar3 = 2_u64
    UChar4 = 3_u64
    Char2 = 4_u64
    Char3 = 5_u64
    Char4 = 6_u64
    UChar2Normalized = 7_u64
    UChar3Normalized = 8_u64
    UChar4Normalized = 9_u64
    Char2Normalized = 10_u64
    Char3Normalized = 11_u64
    Char4Normalized = 12_u64
    UShort2 = 13_u64
    UShort3 = 14_u64
    UShort4 = 15_u64
    Short2 = 16_u64
    Short3 = 17_u64
    Short4 = 18_u64
    UShort2Normalized = 19_u64
    UShort3Normalized = 20_u64
    UShort4Normalized = 21_u64
    Short2Normalized = 22_u64
    Short3Normalized = 23_u64
    Short4Normalized = 24_u64
    Half2 = 25_u64
    Half3 = 26_u64
    Half4 = 27_u64
    Float = 28_u64
    Float2 = 29_u64
    Float3 = 30_u64
    Float4 = 31_u64
    Int = 32_u64
    Int2 = 33_u64
    Int3 = 34_u64
    Int4 = 35_u64
    UInt = 36_u64
    UInt2 = 37_u64
    UInt3 = 38_u64
    UInt4 = 39_u64
    Int1010102Normalized = 40_u64
    UInt1010102Normalized = 41_u64
    UChar4Normalized_BGRA = 42_u64
    UChar = 45_u64
    Char = 46_u64
    UCharNormalized = 47_u64
    CharNormalized = 48_u64
    UShort = 49_u64
    Short = 50_u64
    UShortNormalized = 51_u64
    ShortNormalized = 52_u64
    Half = 53_u64
    FloatRG11B10 = 54_u64
    FloatRGB9E5 = 55_u64
  end
  enum StepFunction : UInt64
    Constant = 0_u64
    PerVertex = 1_u64
    PerInstance = 2_u64
    PerPatch = 3_u64
    PerPatchControlPoint = 4_u64
    ThreadPositionInGridX = 5_u64
    ThreadPositionInGridY = 6_u64
    ThreadPositionInGridXIndexed = 7_u64
    ThreadPositionInGridYIndexed = 8_u64
  end
  enum Mutability : UInt64
    Default = 0_u64
    Mutable = 1_u64
    Immutable = 2_u64
  end
  enum ShaderValidation : Int64
    Default = 0_i64
    Enabled = 1_i64
    Disabled = 2_i64
  end
  enum PrimitiveType : UInt64
    Point = 0_u64
    Line = 1_u64
    LineStrip = 2_u64
    Triangle = 3_u64
    TriangleStrip = 4_u64
  end
  enum VisibilityResultMode : UInt64
    Disabled = 0_u64
    Boolean = 1_u64
    Counting = 2_u64
  end
  enum CullMode : UInt64
    None = 0_u64
    Front = 1_u64
    Back = 2_u64
  end
  enum Winding : UInt64
    Clockwise = 0_u64
    CounterClockwise = 1_u64
  end
  enum DepthClipMode : UInt64
    Clip = 0_u64
    Clamp = 1_u64
  end
  enum TriangleFillMode : UInt64
    Fill = 0_u64
    Lines = 1_u64
  end
  enum RenderStages : UInt64
    RenderStageVertex = 1_u64
    RenderStageFragment = 2_u64
    RenderStageTile = 4_u64
    RenderStageObject = 8_u64
    RenderStageMesh = 16_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum BlendFactor : UInt64
    Zero = 0_u64
    One = 1_u64
    SourceColor = 2_u64
    OneMinusSourceColor = 3_u64
    SourceAlpha = 4_u64
    OneMinusSourceAlpha = 5_u64
    DestinationColor = 6_u64
    OneMinusDestinationColor = 7_u64
    DestinationAlpha = 8_u64
    OneMinusDestinationAlpha = 9_u64
    SourceAlphaSaturated = 10_u64
    BlendColor = 11_u64
    OneMinusBlendColor = 12_u64
    BlendAlpha = 13_u64
    OneMinusBlendAlpha = 14_u64
    Source1Color = 15_u64
    OneMinusSource1Color = 16_u64
    Source1Alpha = 17_u64
    OneMinusSource1Alpha = 18_u64
    Unspecialized = 19_u64
  end
  enum BlendOperation : UInt64
    Add = 0_u64
    Subtract = 1_u64
    ReverseSubtract = 2_u64
    Min = 3_u64
    Max = 4_u64
    Unspecialized = 5_u64
  end
  enum ColorWriteMask : UInt64
    None = 0_u64
    Red = 8_u64
    Green = 4_u64
    Blue = 2_u64
    Alpha = 1_u64
    All = 15_u64
    Unspecialized = 16_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum PrimitiveTopologyClass : UInt64
    Unspecified = 0_u64
    Point = 1_u64
    Line = 2_u64
    Triangle = 3_u64
  end
  enum TessellationPartitionMode : UInt64
    Pow2 = 0_u64
    Integer = 1_u64
    FractionalOdd = 2_u64
    FractionalEven = 3_u64
  end
  enum TessellationFactorStepFunction : UInt64
    Constant = 0_u64
    PerPatch = 1_u64
    PerInstance = 2_u64
    PerPatchAndPerInstance = 3_u64
  end
  enum TessellationFactorFormat : UInt64
    Half = 0_u64
  end
  enum TessellationControlPointIndexType : UInt64
    None = 0_u64
    UInt16 = 1_u64
    UInt32 = 2_u64
  end
  enum SamplerMinMagFilter : UInt64
    Nearest = 0_u64
    Linear = 1_u64
  end
  enum SamplerMipFilter : UInt64
    NotMipmapped = 0_u64
    Nearest = 1_u64
    Linear = 2_u64
  end
  enum SamplerAddressMode : UInt64
    ClampToEdge = 0_u64
    MirrorClampToEdge = 1_u64
    Repeat = 2_u64
    MirrorRepeat = 3_u64
    ClampToZero = 4_u64
    ClampToBorderColor = 5_u64
  end
  enum SamplerBorderColor : UInt64
    TransparentBlack = 0_u64
    OpaqueBlack = 1_u64
    OpaqueWhite = 2_u64
  end
  enum SamplerReductionMode : UInt64
    WeightedAverage = 0_u64
    Minimum = 1_u64
    Maximum = 2_u64
  end
  enum AccelerationStructureRefitOptions : UInt64
    AccelerationStructureRefitOptionVertexData = 1_u64
    AccelerationStructureRefitOptionPerPrimitiveData = 2_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum AccelerationStructureUsage : UInt64
    None = 0_u64
    Refit = 1_u64
    PreferFastBuild = 2_u64
    ExtendedLimits = 4_u64
    PreferFastIntersection = 16_u64
    MinimizeMemory = 32_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum AccelerationStructureInstanceOptions : UInt32
    AccelerationStructureInstanceOptionNone = 0_u32
    AccelerationStructureInstanceOptionDisableTriangleCulling = 1_u32
    AccelerationStructureInstanceOptionTriangleFrontFacingWindingCounterClockwise = 2_u32
    AccelerationStructureInstanceOptionOpaque = 4_u32
    AccelerationStructureInstanceOptionNonOpaque = 8_u32
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum MatrixLayout : Int64
    ColumnMajor = 0_i64
    RowMajor = 1_i64
  end
  enum MotionBorderMode : UInt32
    Clamp = 0_u32
    Vanish = 1_u32
  end
  enum CurveType : Int64
    Round = 0_i64
    Flat = 1_i64
  end
  enum CurveBasis : Int64
    BSpline = 0_i64
    CatmullRom = 1_i64
    Linear = 2_i64
    Bezier = 3_i64
  end
  enum CurveEndCaps : Int64
    None = 0_i64
    Disk = 1_i64
    Sphere = 2_i64
  end
  enum AccelerationStructureInstanceDescriptorType : UInt64
    Default = 0_u64
    UserID = 1_u64
    Motion = 2_u64
    Indirect = 3_u64
    IndirectMotion = 4_u64
  end
  enum TransformType : Int64
    PackedFloat4x3 = 0_i64
    Component = 1_i64
  end
  enum HeapType : Int64
    Automatic = 0_i64
    Placement = 1_i64
    Sparse = 2_i64
  end
  enum Metal4VisibilityOptions : UInt64
    Type4VisibilityOptionNone = 0_u64
    Type4VisibilityOptionDevice = 1_u64
    Type4VisibilityOptionResourceAlias = 2_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum Metal4RenderEncoderOptions : UInt64
    Type4RenderEncoderOptionNone = 0_u64
    Type4RenderEncoderOptionSuspending = 1_u64
    Type4RenderEncoderOptionResuming = 2_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum Metal4CommandQueueError : Int64
    None = 0_i64
    Timeout = 1_i64
    NotPermitted = 2_i64
    OutOfMemory = 3_i64
    DeviceRemoved = 4_i64
    AccessRevoked = 5_i64
    Internal = 6_i64
  end
  enum CaptureError : Int64
    NotSupported = 1_i64
    AlreadyCapturing = 2_i64
    InvalidDescriptor = 3_i64
  end
  enum CaptureDestination : Int64
    DeveloperTools = 1_i64
    GPUTraceDocument = 2_i64
  end
  enum IndirectCommandType : UInt64
    Draw = 1_u64
    DrawIndexed = 2_u64
    DrawPatches = 4_u64
    DrawIndexedPatches = 8_u64
    ConcurrentDispatch = 32_u64
    ConcurrentDispatchThreads = 64_u64
    DrawMeshThreadgroups = 128_u64
    DrawMeshThreads = 256_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum FunctionLogType : UInt64
    Validation = 0_u64
  end
  enum DynamicLibraryError : UInt64
    None = 0_u64
    InvalidFile = 1_u64
    CompilationFailure = 2_u64
    UnresolvedInstallName = 3_u64
    DependencyLoadFailure = 4_u64
    Unsupported = 5_u64
  end
  enum LogLevel : Int64
    Undefined = 0_i64
    Debug = 1_i64
    Info = 2_i64
    Notice = 3_i64
    Error = 4_i64
    Fault = 5_i64
  end
  enum LogStateError : UInt64
    InvalidSize = 1_u64
    Invalid = 2_u64
  end
  enum BinaryArchiveError : UInt64
    None = 0_u64
    InvalidFile = 1_u64
    UnexpectedElement = 2_u64
    CompilationFailure = 3_u64
    InternalError = 4_u64
  end
  enum IntersectionFunctionSignature : UInt64
    None = 0_u64
    Instancing = 1_u64
    TriangleData = 2_u64
    WorldSpaceData = 4_u64
    InstanceMotion = 8_u64
    PrimitiveMotion = 16_u64
    ExtendedLimits = 32_u64
    MaxLevels = 64_u64
    CurveData = 128_u64
    IntersectionFunctionBuffer = 256_u64
    UserData = 512_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum StitchedLibraryOptions : UInt64
    StitchedLibraryOptionNone = 0_u64
    StitchedLibraryOptionFailOnBinaryArchiveMiss = 1_u64
    StitchedLibraryOptionStoreLibraryInMetalPipelinesScript = 2_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum IOPriority : Int64
    High = 0_i64
    Normal = 1_i64
    Low = 2_i64
  end
  enum IOCommandQueueType : Int64
    Concurrent = 0_i64
    Serial = 1_i64
  end
  enum IOError : Int64
    URLInvalid = 1_i64
    Internal = 2_i64
  end
  enum IOStatus : Int64
    Pending = 0_i64
    Cancelled = 1_i64
    Error = 2_i64
    Complete = 3_i64
  end
  enum IOCompressionStatus : Int64
    Complete = 0_i64
    Error = 1_i64
  end
  enum Metal4ShaderReflection : UInt64
    None = 0_u64
    BindingInfo = 1_u64
    BufferTypeInfo = 2_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum Metal4AlphaToOneState : Int64
    Disabled = 0_i64
    Enabled = 1_i64
  end
  enum Metal4AlphaToCoverageState : Int64
    Disabled = 0_i64
    Enabled = 1_i64
  end
  enum Metal4BlendState : Int64
    Disabled = 0_i64
    Enabled = 1_i64
    Unspecialized = 2_i64
  end
  enum Metal4IndirectCommandBufferSupportState : Int64
    Disabled = 0_i64
    Enabled = 1_i64
  end
  enum Metal4LogicalToPhysicalColorAttachmentMappingState : Int64
    Identity = 0_i64
    Inherited = 1_i64
  end
  enum Metal4PipelineDataSetSerializerConfiguration : UInt64
    CaptureDescriptors = 1_u64
    CaptureBinaries = 2_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
  enum Metal4BinaryFunctionOptions : UInt64
    Type4BinaryFunctionOptionNone = 0_u64
    Type4BinaryFunctionOptionPipelineIndependent = 2_u64
    def |(other : self) : self
      self.class.new(value | other.value)
    end
    def &(other : self) : self
      self.class.new(value & other.value)
    end
  end
end
