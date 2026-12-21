import Exponential_Shims

extension Swift::Double: Exponential.`Protocol` {
    public static func exp(_ x: Double) -> Double { exponential_exp(x) }
    public static func expm1(_ x: Double) -> Double { exponential_expm1(x) }
    public static func exp2(_ x: Double) -> Double { exponential_exp2(x) }
    public static func log(_ x: Double) -> Double { exponential_log(x) }
    public static func log1p(_ x: Double) -> Double { exponential_log1p(x) }
    public static func log2(_ x: Double) -> Double { exponential_log2(x) }
    public static func log10(_ x: Double) -> Double { exponential_log10(x) }
}
