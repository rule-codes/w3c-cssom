/// Every code point the serialization escapes is ASCII; every code point at or above
/// U+0080 is copied as it is. So the UTF-8 bytes are scanned, and a byte at or above
/// 0x80, which is part of such a code point, is copied.
func serializeIdentifier(_ identifier: String) -> String {
    guard !identifier.isEmpty else {
        return ""
    }

    let bytes = Array(identifier.utf8)
    var result: [UInt8] = []
    result.reserveCapacity(bytes.count)

    for (index, byte) in bytes.enumerated() {
        if byte == 0x00 {
            result.append(contentsOf: "\u{FFFD}".utf8)
            continue
        }

        if (byte >= 0x01 && byte <= 0x1F) || byte == 0x7F {
            result.append(contentsOf: escapeAsCodePoint(byte))
            continue
        }

        if index == 0 && byte >= 0x30 && byte <= 0x39 {
            result.append(contentsOf: escapeAsCodePoint(byte))
            continue
        }

        if index == 1 && bytes[0] == 0x2D && byte >= 0x30 && byte <= 0x39 {
            result.append(contentsOf: escapeAsCodePoint(byte))
            continue
        }

        if index == 0 && bytes.count == 1 && byte == 0x2D {
            result.append(contentsOf: "\\-".utf8)
            continue
        }

        if isValidIdentifierByte(byte) {
            result.append(byte)
            continue
        }

        result.append(0x5C)
        result.append(byte)
    }

    return String(decoding: result, as: UTF8.self)
}

private func isValidIdentifierByte(_ byte: UInt8) -> Bool {
    (byte >= 0x41 && byte <= 0x5A)
        || (byte >= 0x61 && byte <= 0x7A)
        || (byte >= 0x30 && byte <= 0x39)
        || byte == 0x2D
        || byte == 0x5F
        || byte >= 0x80
}

private func escapeAsCodePoint(_ byte: UInt8) -> String.UTF8View {
    "\\\(String(byte, radix: 16)) ".utf8
}
