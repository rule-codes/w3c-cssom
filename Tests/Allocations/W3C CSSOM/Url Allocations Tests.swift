#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_9110
    import Testing
    import W3C_CSSOM

    extension Allocations {
        @Test
        func `W3C.CSSOM.Url.dataUrl(mimeType:base64Data:) makes at most one allocation`() throws {
            let mimeType = try IETF.RFC.`9110`.MediaType("image/png")
            Self.record("W3C.CSSOM.Url.dataUrl(mimeType:base64Data:)", expected: 1) {
                Benchmark.consume(W3C.CSSOM.Url.dataUrl(mimeType: mimeType, base64Data: "iVBORw0KGgo="))
            }
        }
    }
#endif
