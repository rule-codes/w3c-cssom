public import IETF_RFC_9110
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
        mimeType: IETF.RFC.`9110`.MediaType,
        base64Data: Swift.String
    ) -> W3C.CSSOM.Url {
        let mediaType = mimeType.description
        var dataUrl = ""
        dataUrl.reserveCapacity(13 + mediaType.utf8.count + base64Data.utf8.count)
        dataUrl += "data:"
        dataUrl += mediaType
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
