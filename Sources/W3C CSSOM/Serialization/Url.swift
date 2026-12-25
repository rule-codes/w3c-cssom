public import Byte
public import W3C
public import WHATWG_Fetch
public import WHATWG_MIMESniff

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
        mimeType: WHATWG.MIMESniff.MIMEType,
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
