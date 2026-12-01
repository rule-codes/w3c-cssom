import Testing

@testable import W3C_CSSOM

@Suite
struct `W3C.CSSOM.Local Tests` {
    @Test
    func `a local font name is serialized as a string`() {
        #expect(W3C.CSSOM.Local("Inter").description == #"local("Inter")"#)
        #expect(W3C.CSSOM.Local(#"My "Font""#).description == #"local("My \"Font\"")"#)
    }
}
