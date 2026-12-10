public import Exponential

extension Exponential {

    @frozen
    public enum Laws {}
}

extension Exponential.Laws {

    @inlinable
    static func near<T: FloatingPoint>(_ value: T, _ expected: T, within tolerance: T) -> Bool {
        (value - expected).magnitude <= tolerance
    }

    @inlinable
    static func negativeZero<T: FloatingPoint>(_ value: T) -> Bool {
        value == 0 && value.sign == .minus
    }
}

extension Exponential.Laws {

    @inlinable
    public static func exact<T: Exponential.`Protocol`>(_: T.Type, within tolerance: T = 0) -> Bool {
        near(T.exp(0), 1, within: tolerance)
            && near(T.exp2(3), 8, within: tolerance)
            && near(T.log(1), 0, within: tolerance)
            && near(T.log2(8), 3, within: tolerance)
            && near(T.log10(100), 2, within: tolerance)
    }

    @inlinable
    public static func limits<T: Exponential.`Protocol`>(_: T.Type) -> Bool {
        T.exp(-.infinity) == 0
            && T.exp(.infinity) == .infinity
            && T.expm1(-.infinity) == -1
            && T.log(0) == -.infinity
            && T.log1p(-1) == -.infinity
    }

    @inlinable
    public static func domain<T: Exponential.`Protocol`>(_: T.Type) -> Bool {
        T.log(-1).isNaN
            && T.log(-.infinity).isNaN
            && T.log1p(-2).isNaN
            && T.log1p(-.infinity).isNaN
    }

    @inlinable
    public static func nan<T: Exponential.`Protocol`>(_: T.Type) -> Bool {
        T.exp(.nan).isNaN
            && T.expm1(.nan).isNaN
            && T.exp2(.nan).isNaN
            && T.log(.nan).isNaN
            && T.log1p(.nan).isNaN
            && T.log2(.nan).isNaN
            && T.log10(.nan).isNaN
    }

    @inlinable
    public static func tiny<T: Exponential.`Protocol`>(_: T.Type) -> Bool {
        let x = T.ulpOfOne / 4
        return 1 + x == 1
            && T.expm1(x) == x
            && T.log1p(x) == x
            && T.expm1(-x) == -x
            && T.log1p(-x) == -x
    }

    @inlinable
    public static func zero<T: Exponential.`Protocol`>(_: T.Type) -> Bool {
        negativeZero(T.expm1(-T.zero)) && negativeZero(T.log1p(-T.zero))
    }
}
