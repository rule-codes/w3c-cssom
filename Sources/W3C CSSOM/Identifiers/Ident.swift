public import W3C

extension W3C.CSSOM {
    @frozen public struct Ident: Sendable, Hashable {

        public let value: Swift.String

        public init(_ value: Swift.String) {
            self.value = value
        }
    }
}

extension W3C.CSSOM.Ident: ExpressibleByStringLiteral {
    public init(stringLiteral value: Swift.String) {
        self.value = value
    }
}

extension W3C.CSSOM.Ident: CustomStringConvertible {

    public var description: Swift.String {
        return serializeIdentifier(value)
    }
}

extension W3C.CSSOM.Ident {

    public func serialize<Buffer: RangeReplaceableCollection>(
        into buffer: inout Buffer
    ) where Buffer.Element == UInt8 {
        serializeIdentifier(value, into: &buffer)
    }
}
