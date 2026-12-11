public import W3C

extension W3C.CSSOM {
    @frozen public struct DashedIdent: Sendable, Hashable {

        public let value: Swift.String

        public init(_ value: Swift.String) {
            if value.hasPrefix("--") {
                self.value = Swift.String(value.dropFirst(2))
            } else {
                self.value = value
            }
        }

        public init(stringLiteral value: Swift.String) {
            self.init(value)
        }
    }
}

extension W3C.CSSOM.DashedIdent {

    public static func custom(_ value: Swift.String) -> W3C.CSSOM.DashedIdent {
        return W3C.CSSOM.DashedIdent(value)
    }

    public static func `var`(_ name: W3C.CSSOM.DashedIdent) -> Swift.String {
        return "var(\(name))"
    }

    public static func `var`(_ name: W3C.CSSOM.DashedIdent, fallback: Swift.String) -> Swift.String {
        return "var(\(name), \(fallback))"
    }
}

extension W3C.CSSOM.DashedIdent: ExpressibleByStringLiteral {}

extension W3C.CSSOM.DashedIdent: CustomStringConvertible {

    public var description: Swift.String {
        return "--\(serializeIdentifier(value))"
    }

    public func `var`() -> Swift.String {
        return "var(--\(serializeIdentifier(value)))"
    }

    public func `var`(fallback: Swift.String) -> Swift.String {
        return "var(--\(serializeIdentifier(value)), \(fallback))"
    }
}
