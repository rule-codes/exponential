#if canImport(Darwin)
    import Darwin
    extension Swift::Float: Exponential.`Protocol` {
        public static func exp(_ x: Float) -> Float { Darwin.expf(x) }
        public static func expm1(_ x: Float) -> Float { Darwin.expm1f(x) }
        public static func exp2(_ x: Float) -> Float { Darwin.exp2f(x) }
        public static func log(_ x: Float) -> Float { Darwin.logf(x) }
        public static func log1p(_ x: Float) -> Float { Darwin.log1pf(x) }
        public static func log2(_ x: Float) -> Float { Darwin.log2f(x) }
        public static func log10(_ x: Float) -> Float { Darwin.log10f(x) }
    }
#elseif canImport(Glibc)
    import Glibc
    extension Swift::Float: Exponential.`Protocol` {
        public static func exp(_ x: Float) -> Float { Glibc.expf(x) }
        public static func expm1(_ x: Float) -> Float { Glibc.expm1f(x) }
        public static func exp2(_ x: Float) -> Float { Glibc.exp2f(x) }
        public static func log(_ x: Float) -> Float { Glibc.logf(x) }
        public static func log1p(_ x: Float) -> Float { Glibc.log1pf(x) }
        public static func log2(_ x: Float) -> Float { Glibc.log2f(x) }
        public static func log10(_ x: Float) -> Float { Glibc.log10f(x) }
    }
#elseif canImport(Musl)
    import Musl
    extension Swift::Float: Exponential.`Protocol` {
        public static func exp(_ x: Float) -> Float { Musl.expf(x) }
        public static func expm1(_ x: Float) -> Float { Musl.expm1f(x) }
        public static func exp2(_ x: Float) -> Float { Musl.exp2f(x) }
        public static func log(_ x: Float) -> Float { Musl.logf(x) }
        public static func log1p(_ x: Float) -> Float { Musl.log1pf(x) }
        public static func log2(_ x: Float) -> Float { Musl.log2f(x) }
        public static func log10(_ x: Float) -> Float { Musl.log10f(x) }
    }
#elseif canImport(Android)
    import Android
    extension Swift::Float: Exponential.`Protocol` {
        public static func exp(_ x: Float) -> Float { Android.expf(x) }
        public static func expm1(_ x: Float) -> Float { Android.expm1f(x) }
        public static func exp2(_ x: Float) -> Float { Android.exp2f(x) }
        public static func log(_ x: Float) -> Float { Android.logf(x) }
        public static func log1p(_ x: Float) -> Float { Android.log1pf(x) }
        public static func log2(_ x: Float) -> Float { Android.log2f(x) }
        public static func log10(_ x: Float) -> Float { Android.log10f(x) }
    }
#elseif canImport(ucrt)
    import ucrt
    extension Swift::Float: Exponential.`Protocol` {
        public static func exp(_ x: Float) -> Float { ucrt.expf(x) }
        public static func expm1(_ x: Float) -> Float { ucrt.expm1f(x) }
        public static func exp2(_ x: Float) -> Float { ucrt.exp2f(x) }
        public static func log(_ x: Float) -> Float { ucrt.logf(x) }
        public static func log1p(_ x: Float) -> Float { ucrt.log1pf(x) }
        public static func log2(_ x: Float) -> Float { ucrt.log2f(x) }
        public static func log10(_ x: Float) -> Float { ucrt.log10f(x) }
    }
#else
    #error("Exponential needs a C math library on this platform")
#endif
