#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import W3C_CSSOM

    extension Allocations {
        static let ident = W3C.CSSOM.Ident("border-block-start-color")
        static let customIdent = W3C.CSSOM.CustomIdent("border-block-start-color")
        static let dashedIdent = W3C.CSSOM.DashedIdent("--border-block-start-color")

        static let string = W3C.CSSOM.String("Helvetica Neue \"Condensed\"")

        @Test
        func `W3C.CSSOM.String.description makes one allocation, the result`() {
            Self.record("W3C.CSSOM.String.description", expected: 1) { Benchmark.consume(Self.string.description) }
        }

        @Test
        func `W3C.CSSOM.Ident.description of a plain identifier makes no allocation`() {
            Self.record("W3C.CSSOM.Ident.description", expected: 0) { Benchmark.consume(Self.ident.description) }
        }

        @Test
        func `W3C.CSSOM.CustomIdent.description of a plain identifier makes no allocation`() {
            Self.record("W3C.CSSOM.CustomIdent.description", expected: 0) { Benchmark.consume(Self.customIdent.description) }
        }

        @Test
        func `W3C.CSSOM.DashedIdent.description makes one allocation, the result`() {
            Self.record("W3C.CSSOM.DashedIdent.description", expected: 1) { Benchmark.consume(Self.dashedIdent.description) }
        }
    }
#endif
