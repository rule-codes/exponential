import Exponential_Shims

extension Swift::Float: Exponential.`Protocol` {
    public static func exp(_ x: Float) -> Float {
        #if SHADER
            shaderExp(x)
        #else
            exponential_expf(x)
        #endif
    }
    public static func expm1(_ x: Float) -> Float {
        #if SHADER
            shaderExp(x) - 1
        #else
            exponential_expm1f(x)
        #endif
    }
    public static func exp2(_ x: Float) -> Float { exponential_exp2f(x) }
    public static func log(_ x: Float) -> Float { exponential_logf(x) }
    public static func log1p(_ x: Float) -> Float { exponential_log1pf(x) }
    public static func log2(_ x: Float) -> Float { exponential_log2f(x) }
    public static func log10(_ x: Float) -> Float { exponential_log10f(x) }
}
