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
        `var`(serializeIdentifier(name.value), fallback: nil)
    }

    public static func `var`(_ name: W3C.CSSOM.DashedIdent, fallback: Swift.String) -> Swift.String {
        `var`(serializeIdentifier(name.value), fallback: fallback)
    }
}

extension W3C.CSSOM.DashedIdent: ExpressibleByStringLiteral {}

extension W3C.CSSOM.DashedIdent: CustomStringConvertible {

    public var description: Swift.String {
        let identifier = serializeIdentifier(value)
        var result = ""
        result.reserveCapacity(2 + identifier.utf8.count)
        result += "--"
        result += identifier
        return result
    }

    public func `var`() -> Swift.String {
        Self.var(serializeIdentifier(value), fallback: nil)
    }

    public func `var`(fallback: Swift.String) -> Swift.String {
        Self.var(serializeIdentifier(value), fallback: fallback)
    }
}

extension W3C.CSSOM.DashedIdent {

    private static func `var`(_ identifier: Swift.String, fallback: Swift.String?) -> Swift.String {
        var result = ""
        result.reserveCapacity(7 + identifier.utf8.count + (fallback.map { 2 + $0.utf8.count } ?? 0))
        result += "var(--"
        result += identifier
        if let fallback {
            result += ", "
            result += fallback
        }
        result += ")"
        return result
    }
}

extension W3C.CSSOM.DashedIdent {

    public func serialize<Buffer: RangeReplaceableCollection>(
        into buffer: inout Buffer
    ) where Buffer.Element == UInt8 {
        buffer.append(0x2D)
        buffer.append(0x2D)
        serializeIdentifier(value, into: &buffer)
    }

    public func `var`<Buffer: RangeReplaceableCollection>(
        into buffer: inout Buffer,
        fallback: Swift.String? = nil
    ) where Buffer.Element == UInt8 {
        buffer.append(contentsOf: "var(--".utf8)
        serializeIdentifier(value, into: &buffer)
        if let fallback {
            buffer.append(contentsOf: ", ".utf8)
            buffer.append(contentsOf: fallback.utf8)
        }
        buffer.append(0x29)
    }
}
