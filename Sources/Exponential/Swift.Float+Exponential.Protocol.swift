import Exponential_Shims

extension Swift::Float: Exponential.`Protocol` {
    public static func exp(_ x: Float) -> Float { exponential_expf(x) }
    public static func expm1(_ x: Float) -> Float { exponential_expm1f(x) }
    public static func exp2(_ x: Float) -> Float { exponential_exp2f(x) }
    public static func log(_ x: Float) -> Float { exponential_logf(x) }
    public static func log1p(_ x: Float) -> Float { exponential_log1pf(x) }
    public static func log2(_ x: Float) -> Float { exponential_log2f(x) }
    public static func log10(_ x: Float) -> Float { exponential_log10f(x) }
}
