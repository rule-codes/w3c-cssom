public import W3C

extension W3C.CSSOM {
    @frozen public struct CustomIdent: Hashable {

        public let value: Swift.String

        public init(_ value: Swift.String) {
            self.value = value
        }

        public init(stringLiteral value: Swift.String) {
            self.init(value)
        }
    }
}

extension W3C.CSSOM.CustomIdent: ExpressibleByStringLiteral {}

extension W3C.CSSOM.CustomIdent: CustomStringConvertible {

    public var description: Swift.String {
        return serializeIdentifier(value)
    }
}

extension W3C.CSSOM.CustomIdent {

    public func serialize<Buffer: RangeReplaceableCollection>(
        into buffer: inout Buffer
    ) where Buffer.Element == UInt8 {
        serializeIdentifier(value, into: &buffer)
    }
}
