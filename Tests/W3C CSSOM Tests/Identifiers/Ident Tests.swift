import Testing

@testable import W3C_CSSOM

@Suite
struct `W3C.CSSOM.Ident Tests` {

    @Suite
    struct Unit {
        @Test(arguments: [
            ("test", "test"),
            ("my-ident", "my-ident"),
            ("_private", "_private"),
            ("value123", "value123"),
        ])
        func `ident renders correctly`(value: String, expected: String) {
            let ident = W3C.CSSOM.Ident(value)
            #expect(ident.description == expected)
        }

        @Test func `string literal creates ident`() {
            let ident: W3C.CSSOM.Ident = "my-ident"
            #expect(ident.description == "my-ident")
        }

        @Test func `equal idents are equal`() {
            let ident1 = W3C.CSSOM.Ident("test")
            let ident2 = W3C.CSSOM.Ident("test")
            #expect(ident1 == ident2)
        }

        @Test func `different idents are not equal`() {
            let ident1 = W3C.CSSOM.Ident("test1")
            let ident2 = W3C.CSSOM.Ident("test2")
            #expect(ident1 != ident2)
        }

        @Test func `idents can be used in sets`() {
            let set: Set<W3C.CSSOM.Ident> = [
                W3C.CSSOM.Ident("a"),
                W3C.CSSOM.Ident("b"),
                W3C.CSSOM.Ident("a"),
            ]
            #expect(set.count == 2)
        }

        @Test func `idents can be used as dictionary keys`() {
            let dict: [W3C.CSSOM.Ident: String] = [
                W3C.CSSOM.Ident("display"): "block",
                W3C.CSSOM.Ident("position"): "absolute",
            ]
            #expect(dict[W3C.CSSOM.Ident("display")] == "block")
        }

        @Test func `value property returns raw value`() {
            let ident = W3C.CSSOM.Ident("my-ident")
            #expect(ident.value == "my-ident")
        }
    }

    @Suite
    struct `Edge Case` {
        @Test func `single character ident`() {
            let ident = W3C.CSSOM.Ident("a")
            #expect(ident.description == "a")
        }

        @Test func `ident with numbers`() {
            let ident = W3C.CSSOM.Ident("test123")
            #expect(ident.description == "test123")
        }

        @Test func `ident with hyphens`() {
            let ident = W3C.CSSOM.Ident("my-ident-value")
            #expect(ident.description == "my-ident-value")
        }

        @Test func `ident with underscores`() {
            let ident = W3C.CSSOM.Ident("my_ident_value")
            #expect(ident.description == "my_ident_value")
        }

        @Test func `carriage return and line feed in one grapheme are both escaped`() {
            let ident = W3C.CSSOM.Ident("a\r\nb")
            #expect(ident.description == "a\\d \\a b")
        }

        @Test func `case sensitive`() {
            let lower = W3C.CSSOM.Ident("test")
            let upper = W3C.CSSOM.Ident("TEST")
            #expect(lower.description != upper.description)
            #expect(lower != upper)
        }
    }

    @Suite
    struct Integration {
        @Test func `ident in property value`() {
            let value = "display: \(W3C.CSSOM.Ident("block"))"
            #expect(value == "display: block")
        }

        @Test func `ident in keyword value`() {
            let value = "position: \(W3C.CSSOM.Ident("absolute"))"
            #expect(value == "position: absolute")
        }

        @Test func `ident as enum value`() {
            let value = "text-align: \(W3C.CSSOM.Ident("center"))"
            #expect(value == "text-align: center")
        }

        @Test func `display values`() {
            #expect(W3C.CSSOM.Ident("block").description == "block")
            #expect(W3C.CSSOM.Ident("inline").description == "inline")
            #expect(W3C.CSSOM.Ident("flex").description == "flex")
            #expect(W3C.CSSOM.Ident("grid").description == "grid")
            #expect(W3C.CSSOM.Ident("none").description == "none")
        }

        @Test func `position values`() {
            #expect(W3C.CSSOM.Ident("static").description == "static")
            #expect(W3C.CSSOM.Ident("relative").description == "relative")
            #expect(W3C.CSSOM.Ident("absolute").description == "absolute")
            #expect(W3C.CSSOM.Ident("fixed").description == "fixed")
            #expect(W3C.CSSOM.Ident("sticky").description == "sticky")
        }

        @Test func `text-align values`() {
            #expect(W3C.CSSOM.Ident("left").description == "left")
            #expect(W3C.CSSOM.Ident("right").description == "right")
            #expect(W3C.CSSOM.Ident("center").description == "center")
            #expect(W3C.CSSOM.Ident("justify").description == "justify")
        }

        @Test func `overflow values`() {
            #expect(W3C.CSSOM.Ident("visible").description == "visible")
            #expect(W3C.CSSOM.Ident("hidden").description == "hidden")
            #expect(W3C.CSSOM.Ident("scroll").description == "scroll")
            #expect(W3C.CSSOM.Ident("auto").description == "auto")
        }

        @Test func `follows identifier syntax`() {

            let ident = W3C.CSSOM.Ident("myIdent")
            #expect(ident.description == "myIdent")
        }

        @Test func `preserves case`() {

            let lower = W3C.CSSOM.Ident("value")
            let upper = W3C.CSSOM.Ident("VALUE")
            let mixed = W3C.CSSOM.Ident("Value")

            #expect(lower.description == "value")
            #expect(upper.description == "VALUE")
            #expect(mixed.description == "Value")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `W3C.CSSOM.Ident - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `ident creation 100K times`() {
            for i in (0..<100_000) {
                _ = W3C.CSSOM.Ident("ident\(i % 100)")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `ident description 100K times`() {
            let ident = W3C.CSSOM.Ident("block")
            for _ in 0..<100_000 {
                _ = ident.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `ident comparison 100K times`() {
            let ident1 = W3C.CSSOM.Ident("test")
            let ident2 = W3C.CSSOM.Ident("test")
            for _ in 0..<100_000 {
                _ = ident1 == ident2
            }
        }
    }
}

extension `W3C.CSSOM.Ident Tests` {
    @Suite
    struct `Identifier escaping` {
        @Test func `a leading digit, or a digit after a leading hyphen, is a hexadecimal escape`() {
            #expect(W3C.CSSOM.Ident("1st").description == "\\31 st")
            #expect(W3C.CSSOM.Ident("-2x").description == "-\\32 x")
            #expect(W3C.CSSOM.Ident("a1").description == "a1")
        }

        @Test func `a lone hyphen is escaped with a backslash`() {
            #expect(W3C.CSSOM.Ident("-").description == "\\-")
            #expect(W3C.CSSOM.Ident("-a").description == "-a")
        }

        @Test func `other ASCII characters get a backslash and non-ASCII characters are written as is`() {
            #expect(W3C.CSSOM.Ident("a.b c#d").description == "a\\.b\\ c\\#d")
            #expect(W3C.CSSOM.Ident("café-ü_日本").description == "café-ü_日本")
        }

        @Test func `each printable ASCII character after the first is written in its exact form`() {
            let text = String(String.UnicodeScalarView((0x20...0x7E).map { Unicode.Scalar($0 as UInt8) }))
            let expected =
                ##"\ \!\"\#\$\%\&\'\(\)\*\+\,-\.\/0123456789\:\;\<\=\>\?\@"##
                + ##"ABCDEFGHIJKLMNOPQRSTUVWXYZ\[\\\]\^_\`abcdefghijklmnopqrstuvwxyz\{\|\}\~"##
            #expect(W3C.CSSOM.Ident("a" + text).description == "a" + expected)
        }

        @Test(arguments: Array(1...0x1F) + [0x7F])
        func `every control character is a hexadecimal escape`(code: UInt8) {
            let ident = W3C.CSSOM.Ident("a\(Character(Unicode.Scalar(code)))b")
            #expect(ident.description == "a\\\(String(code, radix: 16)) b")
        }

        @Test func `the null character is written as the replacement character`() {
            #expect(W3C.CSSOM.Ident("a\u{0}b").description == "a\u{FFFD}b")
            var buffer: [UInt8] = []
            W3C.CSSOM.Ident("a\u{0}b").serialize(into: &buffer)
            #expect(buffer == [0x61, 0xEF, 0xBF, 0xBD, 0x62])
        }

        @Test(arguments: 0...9)
        func `every digit is escaped at the start and after a leading hyphen only`(digit: Int) {
            #expect(W3C.CSSOM.Ident("\(digit)").description == "\\3\(digit) ")
            #expect(W3C.CSSOM.Ident("-\(digit)").description == "-\\3\(digit) ")
            #expect(W3C.CSSOM.Ident("a\(digit)").description == "a\(digit)")
            #expect(W3C.CSSOM.Ident("--\(digit)").description == "--\(digit)")
        }

        @Test func `an empty identifier is written as nothing`() {
            #expect(W3C.CSSOM.Ident("").description.isEmpty)
            var buffer: [UInt8] = [0x2E]
            W3C.CSSOM.Ident("").serialize(into: &buffer)
            #expect(buffer == [0x2E])
        }
    }
}
