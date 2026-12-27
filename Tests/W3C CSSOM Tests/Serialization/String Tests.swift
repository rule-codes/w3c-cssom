import Testing

@testable import W3C_CSSOM

@Suite
struct `W3C.CSSOM.String Tests` {

    @Suite
    struct Unit {

        @Test(arguments: [
            ("Hello, world!", "\"Hello, world!\""),
            ("Content", "\"Content\""),
            ("", "\"\""),
        ])
        func `string renders correctly`(text: String, expected: String) {
            let str = W3C.CSSOM.String(text)
            #expect(str.description == expected)
        }

        @Test func `double quotes are escaped`() {
            let str = W3C.CSSOM.String("Say \"Hello\"")
            #expect(str.description == "\"Say \\\"Hello\\\"\"")
        }

        @Test func `multiple double quotes are escaped`() {
            let str = W3C.CSSOM.String("\"Quote\" and \"another\"")
            #expect(str.description == "\"\\\"Quote\\\" and \\\"another\\\"\"")
        }

        @Test func `single quotes remain literal`() {
            let str = W3C.CSSOM.String("It's great!")
            #expect(str.description == "\"It's great!\"")
        }

        @Test func `multiple single quotes remain literal`() {
            let str = W3C.CSSOM.String("'Quote' and 'another'")
            #expect(str.description == "\"'Quote' and 'another'\"")
        }

        @Test func `backslashes are escaped`() {
            let str = W3C.CSSOM.String("C:\\Users\\file.txt")
            #expect(str.description == "\"C:\\\\Users\\\\file.txt\"")
        }

        @Test func `newline is escaped as code point`() {

            let str = W3C.CSSOM.String("Line 1\nLine 2")
            #expect(str.description == "\"Line 1\\a Line 2\"")
        }

        @Test func `carriage return and line feed in one grapheme are both escaped`() {
            let string = W3C.CSSOM.String("a\r\nb")
            #expect(string.description == "\"a\\d \\a b\"")
        }

        @Test func `multiple newlines are escaped`() {
            let str = W3C.CSSOM.String("A\nB\nC")
            #expect(str.description == "\"A\\a B\\a C\"")
        }

        @Test func `tab is escaped as code point`() {

            let str = W3C.CSSOM.String("Before\tAfter")
            #expect(str.description == "\"Before\\9 After\"")
        }

        @Test func `control character u0001 is escaped`() {
            let str = W3C.CSSOM.String("Test\u{0001}ing")
            #expect(str.description == "\"Test\\1 ing\"")
        }

        @Test func `control character u001f is escaped`() {
            let str = W3C.CSSOM.String("Test\u{001F}ing")
            #expect(str.description == "\"Test\\1f ing\"")
        }

        @Test func `control character u007f is escaped`() {
            let str = W3C.CSSOM.String("Test\u{007F}ing")
            #expect(str.description == "\"Test\\7f ing\"")
        }

        @Test(arguments: Array(1...0x1F) + [0x7F])
        func `every control character is escaped as its code point`(code: UInt8) {
            let str = W3C.CSSOM.String("a\(Character(Unicode.Scalar(code)))b")
            #expect(str.description == "\"a\\\(String(code, radix: 16)) b\"")
        }

        @Test func `null character is replaced with replacement character`() {

            let str = W3C.CSSOM.String("Before\u{0000}After")
            #expect(str.description == "\"Before\u{FFFD}After\"")
        }

        @Test func `spaces are preserved`() {
            let str = W3C.CSSOM.String("Hello World")
            #expect(str.description == "\"Hello World\"")
        }

        @Test func `unicode characters are preserved`() {
            let str = W3C.CSSOM.String("Hello 世界 🌍")
            #expect(str.description == "\"Hello 世界 🌍\"")
        }

        @Test func `emoji are preserved`() {
            let str = W3C.CSSOM.String("😀😃😄")
            #expect(str.description == "\"😀😃😄\"")
        }

        @Test func `parentheses are preserved`() {
            let str = W3C.CSSOM.String("(Hello)")
            #expect(str.description == "\"(Hello)\"")
        }

        @Test func `commas are preserved`() {
            let str = W3C.CSSOM.String("Hello, World")
            #expect(str.description == "\"Hello, World\"")
        }

        @Test func `string literal creates css string`() {
            let str: W3C.CSSOM.String = "my-string"
            #expect(str.description == "\"my-string\"")
        }

        @Test func `equal strings are equal`() {
            let str1 = W3C.CSSOM.String("test")
            let str2 = W3C.CSSOM.String("test")
            #expect(str1 == str2)
        }

        @Test func `different strings are not equal`() {
            let str1 = W3C.CSSOM.String("test1")
            let str2 = W3C.CSSOM.String("test2")
            #expect(str1 != str2)
        }

        @Test func `strings can be used in sets`() {
            let set: Set<W3C.CSSOM.String> = [
                W3C.CSSOM.String("a"),
                W3C.CSSOM.String("b"),
                W3C.CSSOM.String("a"),
            ]
            #expect(set.count == 2)
        }
    }

    @Suite
    struct `Edge Case` {
        @Test func `empty string`() {
            let str = W3C.CSSOM.String("")
            #expect(str.description == "\"\"")
        }

        @Test func `whitespace only`() {
            let str = W3C.CSSOM.String("   ")
            #expect(str.description == "\"   \"")
        }

        @Test func `very long string`() {
            let longText = String(repeating: "A", count: 1000)
            let str = W3C.CSSOM.String(longText)
            #expect(str.description.hasPrefix("\""))
            #expect(str.description.hasSuffix("\""))
            #expect(str.description.count == 1002)
        }

        @Test func `string with all escape characters`() {
            let str = W3C.CSSOM.String("Quote:\"\nBackslash:\\\nControl:\u{0001}")
            #expect(str.description.contains("\\\""))
            #expect(str.description.contains("\\\\"))
            #expect(str.description.contains("\\a "))
            #expect(str.description.contains("\\1 "))
        }
    }

    @Suite
    struct Integration {
        @Test func `string in content property`() {
            let str = W3C.CSSOM.String("Hello")
            let property = "content: \(str)"
            #expect(property == "content: \"Hello\"")
        }

        @Test func `string in font-family property`() {
            let str = W3C.CSSOM.String("Arial, sans-serif")
            let property = "font-family: \(str)"
            #expect(property == "font-family: \"Arial, sans-serif\"")
        }

        @Test func `string in quotes property`() {
            let open = W3C.CSSOM.String("\u{201C}")
            let close = W3C.CSSOM.String("\u{201D}")
            let property = "quotes: \(open) \(close)"
            #expect(property == "quotes: \"\u{201C}\" \"\u{201D}\"")
        }

        @Test func `follows cssom string serialization rules`() {

            let str = W3C.CSSOM.String("test")
            #expect(str.description.hasPrefix("\""))
            #expect(str.description.hasSuffix("\""))
        }

        @Test func `properly escapes required characters`() {

            let str = W3C.CSSOM.String("Test\"\\\u{0001}")
            let desc = str.description
            #expect(desc.contains("\\\""))
            #expect(desc.contains("\\\\"))
            #expect(desc.contains("\\1 "))
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `W3C.CSSOM.String - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `string creation 100K times`() {
            for i in (0..<100_000) {
                _ = W3C.CSSOM.String("string\(i % 100)")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `string description generation 100K times`() {
            let str = W3C.CSSOM.String("test string")
            for _ in 0..<100_000 {
                _ = str.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `string with escaping 100K times`() {
            let str = W3C.CSSOM.String("Test\"\\\n")
            for _ in 0..<100_000 {
                _ = str.description
            }
        }
    }
}
