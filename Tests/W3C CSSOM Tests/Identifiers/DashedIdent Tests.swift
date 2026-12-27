import Testing

@testable import W3C_CSSOM

@Suite
struct `W3C.CSSOM.DashedIdent Tests` {

    @Suite
    struct Unit {
        @Test(arguments: [
            ("primary-color", "--primary-color"),
            ("font-size", "--font-size"),
            ("my-var", "--my-var"),
        ])
        func `dashed ident auto-prefixes with double dash`(value: String, expected: String) {
            let ident = W3C.CSSOM.DashedIdent(value)
            #expect(ident.description == expected)
        }

        @Test func `double dash prefix is not duplicated`() {
            let ident = W3C.CSSOM.DashedIdent("--already-prefixed")
            #expect(ident.description == "--already-prefixed")
        }

        @Test func `single dash is not treated as prefix`() {
            let ident = W3C.CSSOM.DashedIdent("-single-dash")
            #expect(ident.description == "---single-dash")
        }

        @Test func `var without fallback`() {
            let ident = W3C.CSSOM.DashedIdent("primary-color")
            #expect(ident.var() == "var(--primary-color)")
        }

        @Test func `var with string fallback`() {
            let ident = W3C.CSSOM.DashedIdent("primary-color")
            #expect(ident.var(fallback: "blue") == "var(--primary-color, blue)")
        }

        @Test func `var with numeric fallback`() {
            let ident = W3C.CSSOM.DashedIdent("font-size")
            #expect(ident.var(fallback: "16px") == "var(--font-size, 16px)")
        }

        @Test func `var with complex fallback`() {
            let ident = W3C.CSSOM.DashedIdent("color")
            #expect(ident.var(fallback: "rgba(0, 0, 0, 0.5)") == "var(--color, rgba(0, 0, 0, 0.5))")
        }

        @Test func `var with empty fallback`() {
            let ident = W3C.CSSOM.DashedIdent("test")
            #expect(ident.var(fallback: "") == "var(--test, )")
        }

        @Test func `string literal creates dashed ident`() {
            let ident: W3C.CSSOM.DashedIdent = "theme-color"
            #expect(ident.description == "--theme-color")
        }

        @Test func `equal idents are equal`() {
            let ident1 = W3C.CSSOM.DashedIdent("test")
            let ident2 = W3C.CSSOM.DashedIdent("test")
            #expect(ident1 == ident2)
        }

        @Test func `different idents are not equal`() {
            let ident1 = W3C.CSSOM.DashedIdent("test1")
            let ident2 = W3C.CSSOM.DashedIdent("test2")
            #expect(ident1 != ident2)
        }

        @Test func `idents can be used in sets`() {
            let set: Set<W3C.CSSOM.DashedIdent> = [
                W3C.CSSOM.DashedIdent("a"),
                W3C.CSSOM.DashedIdent("b"),
                W3C.CSSOM.DashedIdent("a"),
            ]
            #expect(set.count == 2)
        }

        @Test func `idents can be used as dictionary keys`() {
            let dict: [W3C.CSSOM.DashedIdent: String] = [
                W3C.CSSOM.DashedIdent("primary-color"): "#007bff",
                W3C.CSSOM.DashedIdent("secondary-color"): "#6c757d",
            ]
            #expect(dict[W3C.CSSOM.DashedIdent("primary-color")] == "#007bff")
        }

        @Test func `value property returns name without prefix`() {
            let ident = W3C.CSSOM.DashedIdent("primary-color")
            #expect(ident.value == "primary-color")
        }

        @Test func `value property for already prefixed`() {
            let ident = W3C.CSSOM.DashedIdent("--primary-color")
            #expect(ident.value == "primary-color")
        }
    }

    @Suite
    struct `Edge Case` {
        @Test func `single character after dashes`() {
            let ident = W3C.CSSOM.DashedIdent("a")
            #expect(ident.description == "--a")
        }

        @Test func `numbers in name`() {
            let ident = W3C.CSSOM.DashedIdent("color123")
            #expect(ident.description == "--color123")
        }

        @Test func `multiple hyphens in name`() {
            let ident = W3C.CSSOM.DashedIdent("my-custom-color-value")
            #expect(ident.description == "--my-custom-color-value")
        }

        @Test func `underscores in name`() {
            let ident = W3C.CSSOM.DashedIdent("my_custom_var")
            #expect(ident.description == "--my_custom_var")
        }

        @Test func `case sensitive`() {
            let lower = W3C.CSSOM.DashedIdent("myvar")
            let upper = W3C.CSSOM.DashedIdent("MYVAR")
            #expect(lower.description != upper.description)
            #expect(lower != upper)
        }
    }

    @Suite
    struct Integration {
        @Test func `custom property declaration`() {
            let declaration = "\(W3C.CSSOM.DashedIdent("primary-color")): blue"
            #expect(declaration == "--primary-color: blue")
        }

        @Test func `custom property usage in color`() {
            let color = "color: \(W3C.CSSOM.DashedIdent("text-color").var())"
            #expect(color == "color: var(--text-color)")
        }

        @Test func `custom property with fallback in background`() {
            let bg = "background: \(W3C.CSSOM.DashedIdent("bg-color").var(fallback: "#fff"))"
            #expect(bg == "background: var(--bg-color, #fff)")
        }

        @Test func `var with var fallback`() {
            let primary = W3C.CSSOM.DashedIdent("primary")
            let fallback = W3C.CSSOM.DashedIdent("secondary")
            let result = primary.var(fallback: fallback.var())
            #expect(result == "var(--primary, var(--secondary))")
        }

        @Test func `var with multiple levels`() {
            let first = W3C.CSSOM.DashedIdent("first")
            let second = W3C.CSSOM.DashedIdent("second")
            let third = W3C.CSSOM.DashedIdent("third")
            let result = first.var(fallback: second.var(fallback: third.var(fallback: "default")))
            #expect(result == "var(--first, var(--second, var(--third, default)))")
        }

        @Test func `follows css variables naming convention`() {

            let ident = W3C.CSSOM.DashedIdent("my-var")
            #expect(ident.description.hasPrefix("--"))
        }

        @Test func `can be used in custom property declaration`() {

            let prop = "\(W3C.CSSOM.DashedIdent("theme")): value"
            #expect(prop == "--theme: value")
        }

        @Test func `can be used in var function`() {

            let varUsage = W3C.CSSOM.DashedIdent("theme").var()
            #expect(varUsage.hasPrefix("var(--"))
            #expect(varUsage.hasSuffix(")"))
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `W3C.CSSOM.DashedIdent - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `dashed ident creation 100K times`() {
            for i in (0..<100_000) {
                _ = W3C.CSSOM.DashedIdent("var\(i % 100)")
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `dashed ident description 100K times`() {
            let ident = W3C.CSSOM.DashedIdent("theme-color")
            for _ in 0..<100_000 {
                _ = ident.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `var() function 100K times`() {
            let ident = W3C.CSSOM.DashedIdent("color")
            for _ in 0..<100_000 {
                _ = ident.var(fallback: "blue")
            }
        }
    }
}

extension `W3C.CSSOM.DashedIdent Tests` {
    @Suite
    struct Fallback {
        @Test func `the fallback is written as given, without escaping`() {
            let ident = W3C.CSSOM.DashedIdent("font")
            #expect(ident.var(fallback: "\"Helvetica Neue\", a\\b") == "var(--font, \"Helvetica Neue\", a\\b)")
        }
    }
}

extension `W3C.CSSOM.DashedIdent Tests` {
    @Suite
    struct Buffer {

        @Test func `var is appended to a caller-owned buffer`() {
            var buffer: [UInt8] = Array("a: ".utf8)
            W3C.CSSOM.DashedIdent("--motion").var(into: &buffer)
            #expect(String(decoding: buffer, as: UTF8.self) == "a: var(--motion)")
        }

        @Test func `var is appended with its fallback`() {
            var buffer: [UInt8] = Array("a: ".utf8)
            W3C.CSSOM.DashedIdent("--motion").var(into: &buffer, fallback: "none")
            #expect(String(decoding: buffer, as: UTF8.self) == "a: var(--motion, none)")
        }

        @Test func `escapes are appended like description`() {
            var buffer: [UInt8] = []
            let ident = W3C.CSSOM.DashedIdent("a b\u{01}1\u{0}")
            ident.serialize(into: &buffer)
            #expect(String(decoding: buffer, as: UTF8.self) == ident.description)
        }
    }
}
