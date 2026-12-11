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
