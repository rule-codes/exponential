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
    extension Swift::Float: Exponential.`Protocol` {
        public static func exp(_ x: Float) -> Float {
            #if canImport(Darwin)
                Darwin.expf(x)
            #elseif canImport(Glibc)
                Glibc.expf(x)
            #elseif canImport(Musl)
                Musl.expf(x)
            #elseif canImport(Android)
                Android.expf(x)
            #elseif canImport(ucrt)
                ucrt.expf(x)
            #endif
        }

        public static func expm1(_ x: Float) -> Float {
            #if canImport(Darwin)
                Darwin.expm1f(x)
            #elseif canImport(Glibc)
                Glibc.expm1f(x)
            #elseif canImport(Musl)
                Musl.expm1f(x)
            #elseif canImport(Android)
                Android.expm1f(x)
            #elseif canImport(ucrt)
                ucrt.expm1f(x)
            #endif
        }

        public static func exp2(_ x: Float) -> Float {
            #if canImport(Darwin)
                Darwin.exp2f(x)
            #elseif canImport(Glibc)
                Glibc.exp2f(x)
            #elseif canImport(Musl)
                Musl.exp2f(x)
            #elseif canImport(Android)
                Android.exp2f(x)
            #elseif canImport(ucrt)
                ucrt.exp2f(x)
            #endif
        }

        public static func log(_ x: Float) -> Float {
            #if canImport(Darwin)
                Darwin.logf(x)
            #elseif canImport(Glibc)
                Glibc.logf(x)
            #elseif canImport(Musl)
                Musl.logf(x)
            #elseif canImport(Android)
                Android.logf(x)
            #elseif canImport(ucrt)
                ucrt.logf(x)
            #endif
        }

        public static func log1p(_ x: Float) -> Float {
            #if canImport(Darwin)
                Darwin.log1pf(x)
            #elseif canImport(Glibc)
                Glibc.log1pf(x)
            #elseif canImport(Musl)
                Musl.log1pf(x)
            #elseif canImport(Android)
                Android.log1pf(x)
            #elseif canImport(ucrt)
                ucrt.log1pf(x)
            #endif
        }

        public static func log2(_ x: Float) -> Float {
            #if canImport(Darwin)
                Darwin.log2f(x)
            #elseif canImport(Glibc)
                Glibc.log2f(x)
            #elseif canImport(Musl)
                Musl.log2f(x)
            #elseif canImport(Android)
                Android.log2f(x)
            #elseif canImport(ucrt)
                ucrt.log2f(x)
            #endif
        }

        public static func log10(_ x: Float) -> Float {
            #if canImport(Darwin)
                Darwin.log10f(x)
            #elseif canImport(Glibc)
                Glibc.log10f(x)
            #elseif canImport(Musl)
                Musl.log10f(x)
            #elseif canImport(Android)
                Android.log10f(x)
            #elseif canImport(ucrt)
                ucrt.log10f(x)
            #endif
        }
    }
#endif
