import Testing
import W3C_CSSOM

enum `Identifier Buffer Tests` {}

extension `Identifier Buffer Tests` {
    @Suite struct `An identifier written into a byte buffer` {

        @Test func `an identifier and a custom identifier append the bytes of their description`() {
            let ident = W3C.CSSOM.Ident("1a b")
            let custom = W3C.CSSOM.CustomIdent("1a b")
            var first: [UInt8] = [0x2E]
            ident.serialize(into: &first)
            #expect(first == [0x2E] + Array(ident.description.utf8))
            var second: [UInt8] = [0x23]
            custom.serialize(into: &second)
            #expect(second == [0x23] + Array(custom.description.utf8))
        }
    }
}
