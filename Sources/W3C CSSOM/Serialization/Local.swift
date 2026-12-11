public import W3C

extension W3C.CSSOM {
    @frozen public struct Local: Sendable, Hashable {

        public let value: Swift.String

        public init(_ value: Swift.String) {
            self.value = value
        }
    }
}

extension W3C.CSSOM.Local: CustomStringConvertible {

    public var description: Swift.String {
        return "local(\(serializeString(value)))"
    }
}

extension W3C.CSSOM.Local: ExpressibleByStringLiteral {

    public init(stringLiteral value: Swift.String) {
        self.init(value)
    }
}
