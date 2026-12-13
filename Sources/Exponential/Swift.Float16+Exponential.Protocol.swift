#if os(iOS) || os(tvOS) || os(watchOS) || os(visionOS) || ((os(macOS) || targetEnvironment(macCatalyst)) && arch(arm64))
    extension Swift::Float16: Exponential.`Protocol` {
        public static func exp(_ x: Float16) -> Float16 { Float16(Float.exp(Float(x))) }
        public static func expm1(_ x: Float16) -> Float16 { Float16(Float.expm1(Float(x))) }
        public static func exp2(_ x: Float16) -> Float16 { Float16(Float.exp2(Float(x))) }
        public static func log(_ x: Float16) -> Float16 { Float16(Float.log(Float(x))) }
        public static func log1p(_ x: Float16) -> Float16 { Float16(Float.log1p(Float(x))) }
        public static func log2(_ x: Float16) -> Float16 { Float16(Float.log2(Float(x))) }
        public static func log10(_ x: Float16) -> Float16 { Float16(Float.log10(Float(x))) }
    }
#endif
