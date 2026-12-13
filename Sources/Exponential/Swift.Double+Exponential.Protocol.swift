#if canImport(Darwin)
    import Darwin
#elseif canImport(Glibc)
    import Glibc
#elseif canImport(Musl)
    import Musl
#elseif canImport(Android)
    import Android
#elseif canImport(ucrt)
    import ucrt
#endif

#if canImport(Darwin) || canImport(Glibc) || canImport(Musl) || canImport(Android) || canImport(ucrt)
    extension Swift::Double: Exponential.`Protocol` {
        public static func exp(_ x: Double) -> Double {
            #if canImport(Darwin)
                Darwin.exp(x)
            #elseif canImport(Glibc)
                Glibc.exp(x)
            #elseif canImport(Musl)
                Musl.exp(x)
            #elseif canImport(Android)
                Android.exp(x)
            #elseif canImport(ucrt)
                ucrt.exp(x)
            #endif
        }

        public static func expm1(_ x: Double) -> Double {
            #if canImport(Darwin)
                Darwin.expm1(x)
            #elseif canImport(Glibc)
                Glibc.expm1(x)
            #elseif canImport(Musl)
                Musl.expm1(x)
            #elseif canImport(Android)
                Android.expm1(x)
            #elseif canImport(ucrt)
                ucrt.expm1(x)
            #endif
        }

        public static func exp2(_ x: Double) -> Double {
            #if canImport(Darwin)
                Darwin.exp2(x)
            #elseif canImport(Glibc)
                Glibc.exp2(x)
            #elseif canImport(Musl)
                Musl.exp2(x)
            #elseif canImport(Android)
                Android.exp2(x)
            #elseif canImport(ucrt)
                ucrt.exp2(x)
            #endif
        }

        public static func log(_ x: Double) -> Double {
            #if canImport(Darwin)
                Darwin.log(x)
            #elseif canImport(Glibc)
                Glibc.log(x)
            #elseif canImport(Musl)
                Musl.log(x)
            #elseif canImport(Android)
                Android.log(x)
            #elseif canImport(ucrt)
                ucrt.log(x)
            #endif
        }

        public static func log1p(_ x: Double) -> Double {
            #if canImport(Darwin)
                Darwin.log1p(x)
            #elseif canImport(Glibc)
                Glibc.log1p(x)
            #elseif canImport(Musl)
                Musl.log1p(x)
            #elseif canImport(Android)
                Android.log1p(x)
            #elseif canImport(ucrt)
                ucrt.log1p(x)
            #endif
        }

        public static func log2(_ x: Double) -> Double {
            #if canImport(Darwin)
                Darwin.log2(x)
            #elseif canImport(Glibc)
                Glibc.log2(x)
            #elseif canImport(Musl)
                Musl.log2(x)
            #elseif canImport(Android)
                Android.log2(x)
            #elseif canImport(ucrt)
                ucrt.log2(x)
            #endif
        }

        public static func log10(_ x: Double) -> Double {
            #if canImport(Darwin)
                Darwin.log10(x)
            #elseif canImport(Glibc)
                Glibc.log10(x)
            #elseif canImport(Musl)
                Musl.log10(x)
            #elseif canImport(Android)
                Android.log10(x)
            #elseif canImport(ucrt)
                ucrt.log10(x)
            #endif
        }
    }
#endif
