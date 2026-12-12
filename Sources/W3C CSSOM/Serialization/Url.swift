public import W3C

extension W3C.CSSOM {
    @frozen public struct Url: Sendable, Hashable {

        public let value: Swift.String

        public init(_ value: Swift.String) {
            self.value = value
        }
    }
}

extension W3C.CSSOM.Url {

    public static func dataUrl(
        // swift-linter:disable:next raw concept
        // REASON: RFC_9110.MediaType owns this, but W3C CSSOM has no dependencies and swift-rfc-9110 would bring over a hundred packages into it and into all of CSS.
        mimeType: Swift.String,
        base64Data: Swift.String
    ) -> W3C.CSSOM.Url {
        var dataUrl = ""
        dataUrl.reserveCapacity(13 + mimeType.utf8.count + base64Data.utf8.count)
        dataUrl += "data:"
        dataUrl += mimeType
        dataUrl += ";base64,"
        dataUrl += base64Data
        return W3C.CSSOM.Url(dataUrl)
    }
}

extension W3C.CSSOM.Url: CustomStringConvertible {

    public var description: Swift.String {
        return "url(\(serializeString(value)))"
    }
}

extension W3C.CSSOM.Url: ExpressibleByStringLiteral {

    public init(stringLiteral value: Swift.String) {
        self.init(value)
    }
}
