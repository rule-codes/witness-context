import Testing
import Witness_Context

extension Witness.Context {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension Witness.Context.Test.Unit {
    @Test
    func `reexports Witnesses`() {
        #expect(String(reflecting: Witness.self) == "Witness.Witness")
    }
}
