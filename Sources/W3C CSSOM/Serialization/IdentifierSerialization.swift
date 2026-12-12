func serializeIdentifier(_ identifier: String) -> String {
    let bytes = identifier.utf8
    guard let first = bytes.first else {
        return ""
    }

    var result: String?
    var run = bytes.startIndex
    var index = bytes.startIndex
    var offset = 0

    while index < bytes.endIndex {
        let byte = bytes[index]
        let next = bytes.index(after: index)
        let escape: Escape? =
            if byte == 0x00 {
                .replacement
            } else if (byte >= 0x01 && byte <= 0x1F) || byte == 0x7F {
                .codePoint
            } else if offset == 0 && byte >= 0x30 && byte <= 0x39 {
                .codePoint
            } else if offset == 1 && first == 0x2D && byte >= 0x30 && byte <= 0x39 {
                .codePoint
            } else if offset == 0 && next == bytes.endIndex && byte == 0x2D {
                .backslash
            } else if isValidIdentifierByte(byte) {
                nil
            } else {
                .backslash
            }

        if let escape {
            if result == nil {
                var started = ""
                started.reserveCapacity(bytes.count + 8)
                result = started
            }
            result?.append(contentsOf: Substring(bytes[run..<index]))
            switch escape {
            case .replacement:
                result?.append("\u{FFFD}")

            case .codePoint:
                result?.append("\\")
                result?.append(String(byte, radix: 16))
                result?.append(" ")

            case .backslash:
                result?.append("\\")
                result?.append(Character(Unicode.Scalar(byte)))
            }
            run = next
        }

        index = next
        offset += 1
    }

    guard var result else {
        return identifier
    }
    result.append(contentsOf: Substring(bytes[run..<bytes.endIndex]))
    return result
}

private enum Escape {
    case replacement
    case codePoint
    case backslash
}

private func isValidIdentifierByte(_ byte: UInt8) -> Bool {
    (byte >= 0x41 && byte <= 0x5A)
        || (byte >= 0x61 && byte <= 0x7A)
        || (byte >= 0x30 && byte <= 0x39)
        || byte == 0x2D
        || byte == 0x5F
        || byte >= 0x80
}
