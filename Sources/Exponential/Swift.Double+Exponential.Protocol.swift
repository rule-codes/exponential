#if canImport(Darwin)
    import Darwin
    extension Swift::Double: Exponential.`Protocol` {
        public static func exp(_ x: Double) -> Double { Darwin.exp(x) }
        public static func expm1(_ x: Double) -> Double { Darwin.expm1(x) }
        public static func exp2(_ x: Double) -> Double { Darwin.exp2(x) }
        public static func log(_ x: Double) -> Double { Darwin.log(x) }
        public static func log1p(_ x: Double) -> Double { Darwin.log1p(x) }
        public static func log2(_ x: Double) -> Double { Darwin.log2(x) }
        public static func log10(_ x: Double) -> Double { Darwin.log10(x) }
    }
#elseif canImport(Glibc)
    import Glibc
    extension Swift::Double: Exponential.`Protocol` {
        public static func exp(_ x: Double) -> Double { Glibc.exp(x) }
        public static func expm1(_ x: Double) -> Double { Glibc.expm1(x) }
        public static func exp2(_ x: Double) -> Double { Glibc.exp2(x) }
        public static func log(_ x: Double) -> Double { Glibc.log(x) }
        public static func log1p(_ x: Double) -> Double { Glibc.log1p(x) }
        public static func log2(_ x: Double) -> Double { Glibc.log2(x) }
        public static func log10(_ x: Double) -> Double { Glibc.log10(x) }
    }
#elseif canImport(Musl)
    import Musl
    extension Swift::Double: Exponential.`Protocol` {
        public static func exp(_ x: Double) -> Double { Musl.exp(x) }
        public static func expm1(_ x: Double) -> Double { Musl.expm1(x) }
        public static func exp2(_ x: Double) -> Double { Musl.exp2(x) }
        public static func log(_ x: Double) -> Double { Musl.log(x) }
        public static func log1p(_ x: Double) -> Double { Musl.log1p(x) }
        public static func log2(_ x: Double) -> Double { Musl.log2(x) }
        public static func log10(_ x: Double) -> Double { Musl.log10(x) }
    }
#elseif canImport(Android)
    import Android
    extension Swift::Double: Exponential.`Protocol` {
        public static func exp(_ x: Double) -> Double { Android.exp(x) }
        public static func expm1(_ x: Double) -> Double { Android.expm1(x) }
        public static func exp2(_ x: Double) -> Double { Android.exp2(x) }
        public static func log(_ x: Double) -> Double { Android.log(x) }
        public static func log1p(_ x: Double) -> Double { Android.log1p(x) }
        public static func log2(_ x: Double) -> Double { Android.log2(x) }
        public static func log10(_ x: Double) -> Double { Android.log10(x) }
    }
#elseif canImport(ucrt)
    import ucrt
    extension Swift::Double: Exponential.`Protocol` {
        public static func exp(_ x: Double) -> Double { ucrt.exp(x) }
        public static func expm1(_ x: Double) -> Double { ucrt.expm1(x) }
        public static func exp2(_ x: Double) -> Double { ucrt.exp2(x) }
        public static func log(_ x: Double) -> Double { ucrt.log(x) }
        public static func log1p(_ x: Double) -> Double { ucrt.log1p(x) }
        public static func log2(_ x: Double) -> Double { ucrt.log2(x) }
        public static func log10(_ x: Double) -> Double { ucrt.log10(x) }
    }
#else
    #error("Exponential needs a C math library on this platform")
#endif
