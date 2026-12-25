#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Testing
    import W3C_CSSOM
    import WHATWG_MIMESniff

    extension Allocations {
        @Test
        func `W3C.CSSOM.Url.dataUrl(mimeType:body:) makes at most one allocation`() throws {
            let mimeType = try WHATWG.MIMESniff.MIMEType("image/png")
            let body = [Byte](utf8: "iVBORw0KGgo=")
            Self.record("W3C.CSSOM.Url.dataUrl(mimeType:body:)", expected: 1) {
                do throws(any Swift.Error) {
                    Benchmark.consume(try W3C.CSSOM.Url.dataUrl(mimeType: mimeType, body: body))
                } catch {
                    Issue.record(error)
                }
            }
        }
    }
#endif
