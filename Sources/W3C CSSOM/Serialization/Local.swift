public import W3C

extension W3C.CSSOM {
    /// A locally installed font's name, as `local()` takes it in a `src` descriptor.
    public struct Local: Sendable, Hashable {

        public let value: Swift.String

        public init(_ value: Swift.String) {
            self.value = value
        }
    }
}

extension W3C.CSSOM.Local: CustomStringConvertible {

    /// Serialize a LOCAL (CSSOM, section 2.1): `local(`, the name serialized as a string, `)`.
    public var description: Swift.String {
        return "local(\(serializeString(value)))"
    }
}

extension W3C.CSSOM.Local: ExpressibleByStringLiteral {

    public init(stringLiteral value: Swift.String) {
        self.init(value)
    }
}
