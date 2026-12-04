/// Every code point the serialization escapes is ASCII; every code point at or above
/// U+0080 is copied as it is. So the UTF-8 bytes are scanned, and a byte at or above
/// 0x80, which is part of such a code point, is copied.
func serializeString(_ string: String) -> String {
    var result: [UInt8] = [0x22]
    result.reserveCapacity(string.utf8.count + 2)

    for byte in string.utf8 {
        if byte == 0x00 {
            result.append(contentsOf: "\u{FFFD}".utf8)
            continue
        }

        if (byte >= 0x01 && byte <= 0x1F) || byte == 0x7F {
            result.append(contentsOf: escapeAsCodePoint(byte))
            continue
        }

        if byte == 0x22 || byte == 0x5C {
            result.append(0x5C)
            result.append(byte)
            continue
        }

        result.append(byte)
    }

    result.append(0x22)
    return String(decoding: result, as: UTF8.self)
}

private func escapeAsCodePoint(_ byte: UInt8) -> String.UTF8View {
    "\\\(String(byte, radix: 16)) ".utf8
}
