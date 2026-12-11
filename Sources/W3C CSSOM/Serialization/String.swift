public import W3C

extension W3C.CSSOM {
    @frozen public struct String: Sendable, Hashable {

        public let value: Swift.String

        public init(_ value: Swift.String) {
            self.value = value
        }

    }
}

extension W3C.CSSOM.String {

    public static let empty = W3C.CSSOM.String("")
}

extension W3C.CSSOM.String: CustomStringConvertible {

    public var description: Swift.String {
        return serializeString(value)
    }
}

extension W3C.CSSOM.String: ExpressibleByStringLiteral {

    public init(stringLiteral value: Swift.String) {
        self.init(value)
    }
}

extension W3C.CSSOM.String: ExpressibleByStringInterpolation {

}
