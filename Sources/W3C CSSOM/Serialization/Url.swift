public import Byte
public import IETF_RFC_9110
public import W3C
public import WHATWG_Fetch

extension W3C.CSSOM {
    @frozen public struct Url: Hashable {

        public let value: Swift.String

        public init(_ value: Swift.String) {
            self.value = value
        }
    }
}

extension W3C.CSSOM.Url {

    public static func dataUrl(
        mimeType: IETF.RFC.`9110`.MediaType,
        body: [Byte]
    ) throws(WHATWG.Fetch.DataURL.Error) -> W3C.CSSOM.Url {
        let data = WHATWG.Fetch.DataURL(mimeType: mimeType, body: body)
        return W3C.CSSOM.Url(try data.serialized())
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
