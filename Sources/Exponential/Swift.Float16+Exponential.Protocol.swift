#if !((os(macOS) || targetEnvironment(macCatalyst)) && arch(x86_64))
    extension Swift::Float16: Exponential.`Protocol` {
        public static func exp(_ x: Float16) -> Float16 { Float16(Double.exp(Double(x))) }
        public static func expm1(_ x: Float16) -> Float16 { Float16(Double.expm1(Double(x))) }
        public static func exp2(_ x: Float16) -> Float16 { Float16(Double.exp2(Double(x))) }
        public static func log(_ x: Float16) -> Float16 { Float16(Double.log(Double(x))) }
        public static func log1p(_ x: Float16) -> Float16 { Float16(Double.log1p(Double(x))) }
        public static func log2(_ x: Float16) -> Float16 { Float16(Double.log2(Double(x))) }
        public static func log10(_ x: Float16) -> Float16 { Float16(Double.log10(Double(x))) }
    }
#endif
