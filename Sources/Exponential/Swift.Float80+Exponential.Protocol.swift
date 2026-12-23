#if !(os(Windows) || os(Android) || (hasFeature(Embedded) && !os(Linux) && !(os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)))) && (arch(i386) || arch(x86_64))
    import Exponential_Shims

    extension Swift::Float80: Exponential.`Protocol` {
        public static func exp(_ x: Float80) -> Float80 { exponential_expl(x) }
        public static func expm1(_ x: Float80) -> Float80 { exponential_expm1l(x) }
        public static func exp2(_ x: Float80) -> Float80 { exponential_exp2l(x) }
        public static func log(_ x: Float80) -> Float80 { exponential_logl(x) }
        public static func log1p(_ x: Float80) -> Float80 { exponential_log1pl(x) }
        public static func log2(_ x: Float80) -> Float80 { exponential_log2l(x) }
        public static func log10(_ x: Float80) -> Float80 { exponential_log10l(x) }
    }
#endif
