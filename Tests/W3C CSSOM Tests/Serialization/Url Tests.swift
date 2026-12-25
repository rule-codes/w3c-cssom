import Byte
import Testing
import WHATWG_MIMESniff

@testable import W3C_CSSOM

@Suite
struct `W3C.CSSOM.Url Tests` {

    @Suite
    struct Unit {

        @Test(arguments: [
            ("images/background.png", "url(\"images/background.png\")"),
            ("https://example.com/image.jpg", "url(\"https://example.com/image.jpg\")"),
            ("../assets/logo.svg", "url(\"../assets/logo.svg\")"),
            ("/absolute/path.png", "url(\"/absolute/path.png\")"),
        ])
        func `url renders correctly`(path: String, expected: String) {
            let url = W3C.CSSOM.Url(path)
            #expect(url.description == expected)
        }

        @Test func `spaces remain literal`() {
            let url = W3C.CSSOM.Url("images/my background.png")
            #expect(url.description == "url(\"images/my background.png\")")
        }

        @Test func `parentheses remain literal`() {
            let url = W3C.CSSOM.Url("images/photo(1).jpg")
            #expect(url.description == "url(\"images/photo(1).jpg\")")
        }

        @Test func `commas remain literal`() {
            let url = W3C.CSSOM.Url("images/file,name.jpg")
            #expect(url.description == "url(\"images/file,name.jpg\")")
        }

        @Test func `single quotes remain literal`() {

            let url = W3C.CSSOM.Url("images/my'photo'.jpg")
            #expect(url.description == "url(\"images/my'photo'.jpg\")")
        }

        @Test func `double quotes are escaped`() {
            let url = W3C.CSSOM.Url("images/my\"photo\".jpg")
            #expect(url.description == "url(\"images/my\\\"photo\\\".jpg\")")
        }

        @Test func `backslashes are escaped`() {
            let url = W3C.CSSOM.Url("C:\\Users\\file.jpg")
            #expect(url.description == "url(\"C:\\\\Users\\\\file.jpg\")")
        }

        @Test func `newlines are escaped as code points`() {
            let url = W3C.CSSOM.Url("path\nwith\nnewlines")

            #expect(url.description == "url(\"path\\a with\\a newlines\")")
        }

        @Test func `data url takes the shorter form`() throws {
            let text = try W3C.CSSOM.Url.dataUrl(mimeType: try .init("text/plain"), body: [Byte](utf8: "XYZ"))
            let bytes = try W3C.CSSOM.Url.dataUrl(
                mimeType: try .init("image/png"),
                body: [Byte](repeating: Byte(bitPattern: 0), count: 6)
            )

            #expect(text.description == "url(\"data:text/plain,XYZ\")")
            #expect(bytes.description == "url(\"data:image/png;base64,AAAAAAAA\")")
        }

        @Test func `string literal creates url with default quotes`() {
            let url: W3C.CSSOM.Url = "images/photo.jpg"
            #expect(url.description == "url(\"images/photo.jpg\")")
        }

        @Test func `equal urls are equal`() {
            let url1 = W3C.CSSOM.Url("images/photo.jpg")
            let url2 = W3C.CSSOM.Url("images/photo.jpg")
            #expect(url1 == url2)
        }

        @Test func `different urls are not equal`() {
            let url1 = W3C.CSSOM.Url("images/photo1.jpg")
            let url2 = W3C.CSSOM.Url("images/photo2.jpg")
            #expect(url1 != url2)
        }
    }

    @Suite
    struct `Edge Case` {
        @Test func `empty path`() {
            let url = W3C.CSSOM.Url("")
            #expect(url.description == "url(\"\")")
        }

        @Test func `url with query parameters`() {
            let url = W3C.CSSOM.Url("https://example.com/api?param1=value1&param2=value2")
            let expected = "url(\"https://example.com/api?param1=value1&param2=value2\")"
            #expect(url.description == expected)
        }

        @Test func `url with fragment identifier`() {
            let url = W3C.CSSOM.Url("page.html#section")
            #expect(url.description == "url(\"page.html#section\")")
        }

        @Test func `absolute file path`() {
            let url = W3C.CSSOM.Url("/Users/username/images/photo.jpg")
            #expect(url.description == "url(\"/Users/username/images/photo.jpg\")")
        }

        @Test func `url with unicode characters`() {
            let url = W3C.CSSOM.Url("images/文件.jpg")
            #expect(url.description == "url(\"images/文件.jpg\")")
        }

        @Test func `data url with a long binary body`() throws {
            let body = [Byte](repeating: Byte(bitPattern: 0xFF), count: 100)
            let url = try W3C.CSSOM.Url.dataUrl(mimeType: try .init("image/svg+xml"), body: body)
            #expect(url.description.hasPrefix("url(\"data:image/svg+xml;base64,"))
            #expect(url.description.hasSuffix("\")"))
        }
    }

    @Suite
    struct Integration {
        @Test func `url renders correctly in background-image property`() {
            let url = W3C.CSSOM.Url("images/bg.png")
            let property = "background-image: \(url)"
            #expect(property == "background-image: url(\"images/bg.png\")")
        }

        @Test func `url renders correctly in cursor property`() {
            let url = W3C.CSSOM.Url("cursors/pointer.cur")
            let property = "cursor: \(url)"
            #expect(property == "cursor: url(\"cursors/pointer.cur\")")
        }

        @Test func `url renders correctly in content property`() {
            let url = W3C.CSSOM.Url("icons/arrow.svg")
            let property = "content: \(url)"
            #expect(property == "content: url(\"icons/arrow.svg\")")
        }

        @Test func `url renders correctly in list-style-image property`() {
            let url = W3C.CSSOM.Url("bullets/custom.png")
            let property = "list-style-image: \(url)"
            #expect(property == "list-style-image: url(\"bullets/custom.png\")")
        }

        @Test func `follows cssom url serialization`() {

            let url = W3C.CSSOM.Url("path/to/file.jpg")
            #expect(url.description.hasPrefix("url(\""))
            #expect(url.description.hasSuffix("\")"))
        }

        @Test func `uses string serialization rules`() {

            let url = W3C.CSSOM.Url("file\u{0001}name.jpg")
            #expect(url.description.contains("\\1 "))
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `W3C.CSSOM.Url - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `url creation 100K times`() {
            for i in (0..<100_000) {
                _ = W3C.CSSOM.Url("path/file\(i % 100).jpg")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `url description generation 100K times`() {
            let url = W3C.CSSOM.Url("images/background.png")
            for _ in 0..<100_000 {
                _ = url.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `data url creation 100K times`() throws {
            for i in (0..<100_000) {
                _ = try W3C.CSSOM.Url.dataUrl(mimeType: try .init("image/png"), body: [Byte](utf8: "data\(i % 100)"))
            }
        }
    }
}
