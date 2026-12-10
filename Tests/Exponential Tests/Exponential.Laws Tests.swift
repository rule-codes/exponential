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
