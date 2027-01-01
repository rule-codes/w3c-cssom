import Standard_Library_Extensions_Test_Support
import Testing

@testable import W3C_CSSOM

@Suite
struct `W3C.CSSOM.CustomIdent Tests` {

    @Suite
    struct Unit {
        @Test(arguments: [
            ("my-animation", "my-animation"),
            ("slideIn", "slideIn"),
            ("header-main", "header-main"),
            ("_private", "_private"),
        ])
        func `custom ident renders correctly`(value: String, expected: String) {
            let ident = W3C.CSSOM.CustomIdent(value)
            #expect(ident.description == expected)
        }

        @Test func `string literal creates custom ident`() {
            let ident: W3C.CSSOM.CustomIdent = "my-ident"
            #expect(ident.description == "my-ident")
        }

        @Test func `equal idents are equal`() {
            let ident1 = W3C.CSSOM.CustomIdent("test")
            let ident2 = W3C.CSSOM.CustomIdent("test")
            #expect(ident1 == ident2)
        }

        @Test func `different idents are not equal`() {
            let ident1 = W3C.CSSOM.CustomIdent("test1")
            let ident2 = W3C.CSSOM.CustomIdent("test2")
            #expect(ident1 != ident2)
        }

        @Test func `idents can be used in sets`() {
            let set: Set<W3C.CSSOM.CustomIdent> = [
                W3C.CSSOM.CustomIdent("a"),
                W3C.CSSOM.CustomIdent("b"),
                W3C.CSSOM.CustomIdent("a"),
            ]
            #expect(set.count == 2)
        }

        @Test func `idents can be used as dictionary keys`() {
            let dict: [W3C.CSSOM.CustomIdent: String] = [
                W3C.CSSOM.CustomIdent("header"): "Header content",
                W3C.CSSOM.CustomIdent("footer"): "Footer content",
            ]
            #expect(dict[W3C.CSSOM.CustomIdent("header")] == "Header content")
        }

        @Test func `value property returns raw value`() {
            let ident = W3C.CSSOM.CustomIdent("my-ident")
            #expect(ident.value == "my-ident")
        }
    }

    @Suite
    struct `Edge Case` {
        @Test func `single character ident`() {
            let ident = W3C.CSSOM.CustomIdent("a")
            #expect(ident.description == "a")
        }

        @Test func `ident with numbers`() {
            let ident = W3C.CSSOM.CustomIdent("item123")
            #expect(ident.description == "item123")
        }

        @Test func `ident with hyphens`() {
            let ident = W3C.CSSOM.CustomIdent("my-custom-ident")
            #expect(ident.description == "my-custom-ident")
        }

        @Test func `ident with underscores`() {
            let ident = W3C.CSSOM.CustomIdent("my_custom_ident")
            #expect(ident.description == "my_custom_ident")
        }

        @Test func `case sensitive`() {
            let lower = W3C.CSSOM.CustomIdent("test")
            let upper = W3C.CSSOM.CustomIdent("TEST")
            #expect(lower.description != upper.description)
            #expect(lower != upper)
        }
    }

    @Suite
    struct Integration {
        @Test func `custom ident in animation-name`() {
            let animationName = "animation-name: \(W3C.CSSOM.CustomIdent("slideIn"))"
            #expect(animationName == "animation-name: slideIn")
        }

        @Test func `custom ident in grid-area`() {
            let gridArea = "grid-area: \(W3C.CSSOM.CustomIdent("header"))"
            #expect(gridArea == "grid-area: header")
        }

        @Test func `custom ident in list-style-type`() {
            let listStyle = "list-style-type: \(W3C.CSSOM.CustomIdent("custom-counter"))"
            #expect(listStyle == "list-style-type: custom-counter")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `W3C.CSSOM.CustomIdent - Performance` {
        @Test(.hang)
        func `custom ident creation 100K times`() {
            for i in (0..<100_000) {
                _ = W3C.CSSOM.CustomIdent("ident\(i % 100)")
            }
        }

        @Test(.hang)
        func `custom ident description 100K times`() {
            let ident = W3C.CSSOM.CustomIdent("my-animation")
            for _ in 0..<100_000 {
                _ = ident.description
            }
        }
    }
}
