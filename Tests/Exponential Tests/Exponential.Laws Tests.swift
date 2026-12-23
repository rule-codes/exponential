import Exponential_Test_Support
import Testing

enum `Exponential.Laws Tests` {}

extension `Exponential.Laws Tests` {
    @Suite
    struct `Every conformer keeps the laws of Exponential.Protocol` {}
}

extension `Exponential.Laws Tests`.`Every conformer keeps the laws of Exponential.Protocol` {

    @Test
    func `Exponentials and logarithms agree at exact reference values`() {
        #expect(Exponential.Laws.exact(Double.self))
        #expect(Exponential.Laws.exact(Float.self))
    }

    @Test
    func `At an infinite argument or a pole the result is the infinite limit`() {
        #expect(Exponential.Laws.limits(Double.self))
        #expect(Exponential.Laws.limits(Float.self))
    }

    @Test
    func `A logarithm of an argument outside the real domain yields NaN`() {
        #expect(Exponential.Laws.domain(Double.self))
        #expect(Exponential.Laws.domain(Float.self))
    }

    @Test
    func `NaN in gives NaN out`() {
        #expect(Exponential.Laws.nan(Double.self))
        #expect(Exponential.Laws.nan(Float.self))
    }

    @Test
    func `Cancellation sensitive operations retain tiny values`() {
        #expect(Exponential.Laws.tiny(Double.self))
        #expect(Exponential.Laws.tiny(Float.self))
    }

    @Test
    func `Cancellation sensitive operations preserve signed zero`() {
        #expect(Exponential.Laws.zero(Double.self))
        #expect(Exponential.Laws.zero(Float.self))
    }
}

#if !((os(macOS) || targetEnvironment(macCatalyst)) && arch(x86_64))
    extension `Exponential.Laws Tests` {
        @Suite
        struct `Float16 keeps the laws and its precision` {

            @Test
            func `Float16 keeps every law that Float and Double keep`() {
                #expect(Exponential.Laws.exact(Float16.self))
                #expect(Exponential.Laws.limits(Float16.self))
                #expect(Exponential.Laws.domain(Float16.self))
                #expect(Exponential.Laws.nan(Float16.self))
                #expect(Exponential.Laws.tiny(Float16.self))
                #expect(Exponential.Laws.zero(Float16.self))
            }

            @Test
            func `Each result is the nearest one, that of the same function in Double`() {
                func nearest(_ actual: Float16, _ exact: Double) -> Bool {
                    let expected = Float16(exact)
                    return expected.isNaN ? actual.isNaN : actual.bitPattern == expected.bitPattern
                }
                let every = (UInt16.min...UInt16.max).lazy.map { Float16(bitPattern: $0) }
                #expect(every.allSatisfy { nearest(Float16.exp($0), Double.exp(Double($0))) })
                #expect(every.allSatisfy { nearest(Float16.expm1($0), Double.expm1(Double($0))) })
                #expect(every.allSatisfy { nearest(Float16.exp2($0), Double.exp2(Double($0))) })
                #expect(every.allSatisfy { nearest(Float16.log($0), Double.log(Double($0))) })
                #expect(every.allSatisfy { nearest(Float16.log1p($0), Double.log1p(Double($0))) })
                #expect(every.allSatisfy { nearest(Float16.log2($0), Double.log2(Double($0))) })
                #expect(every.allSatisfy { nearest(Float16.log10($0), Double.log10(Double($0))) })
            }
        }
    }
#endif

#if !(os(Windows) || os(Android) || (hasFeature(Embedded) && !os(Linux) && !(os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)))) && (arch(i386) || arch(x86_64))
    extension `Exponential.Laws Tests` {
        @Suite
        struct `Float80 keeps the laws and its precision` {

            @Test
            func `Float80 keeps every law that Float and Double keep`() {
                #expect(Exponential.Laws.exact(Float80.self))
                #expect(Exponential.Laws.limits(Float80.self))
                #expect(Exponential.Laws.domain(Float80.self))
                #expect(Exponential.Laws.nan(Float80.self))
                #expect(Exponential.Laws.tiny(Float80.self))
                #expect(Exponential.Laws.zero(Float80.self))
            }

            @Test
            func `Each function has the precision of Float80`() {
                func expect(_ actual: Float80, _ expected: Float80) {
                    #expect((actual - expected).magnitude <= 4 * expected.ulp)
                    #expect((Float80(Double(expected)) - expected).magnitude > 4 * expected.ulp)
                }
                expect(Float80.exp(1), 2.718281828459045235360287471353)
                expect(Float80.expm1(1), 1.718281828459045235360287471353)
                expect(Float80.exp2(0.5), 1.414213562373095048801688724210)
                expect(Float80.log(2), 0.693147180559945309417232121458)
                expect(Float80.log1p(2), 1.098612288668109691395245236923)
                expect(Float80.log2(10), 3.321928094887362347870319429489)
                expect(Float80.log10(2), 0.301029995663981195213738894724)
            }

            @Test
            func `An exponential beyond the range of Double is finite`() {
                #expect(Float80.exp(11000).isFinite)
                #expect(Float80.exp2(16000).isFinite)
                #expect((Float80.log(Float80.exp(11000)) - 11000).magnitude <= 4 * Float80(11000).ulp)
            }
        }
    }
#endif
