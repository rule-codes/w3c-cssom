func serializeIdentifier(_ identifier: String) -> String {
    guard needsEscape(identifier) else { return identifier }
    var result: [UInt8] = []
    result.reserveCapacity(identifier.utf8.count + 8)
    serializeIdentifier(identifier, into: &result)
    return String(decoding: result, as: UTF8.self)
}

func serializeIdentifier<Buffer: RangeReplaceableCollection>(
    _ identifier: String,
    into buffer: inout Buffer
) where Buffer.Element == UInt8 {
    let bytes = identifier.utf8
    guard let first = bytes.first else {
        return
    }

    var index = bytes.startIndex
    var offset = 0

    while index < bytes.endIndex {
        let byte = bytes[index]
        let next = bytes.index(after: index)

        if byte == 0x00 {
            buffer.append(0xEF)
            buffer.append(0xBF)
            buffer.append(0xBD)
        } else if (byte >= 0x01 && byte <= 0x1F) || byte == 0x7F
            || (offset == 0 && byte >= 0x30 && byte <= 0x39)
            || (offset == 1 && first == 0x2D && byte >= 0x30 && byte <= 0x39)
        {
            buffer.append(0x5C)
            appendHex(byte, into: &buffer)
            buffer.append(0x20)
        } else if offset == 0 && next == bytes.endIndex && byte == 0x2D {
            buffer.append(0x5C)
            buffer.append(byte)
        } else if isValidIdentifierByte(byte) {
            buffer.append(byte)
        } else {
            buffer.append(0x5C)
            buffer.append(byte)
        }

        index = next
        offset += 1
    }
}

func needsEscape(_ identifier: String) -> Bool {
    let bytes = identifier.utf8
    guard let first = bytes.first else { return false }
    if isDigit(first) { return true }
    if first == 0x2D {
        guard let second = bytes.dropFirst().first else { return true }
        if isDigit(second) { return true }
    }
    return !bytes.allSatisfy(isValidIdentifierByte)
}

private func isDigit(_ byte: UInt8) -> Bool { byte >= 0x30 && byte <= 0x39 }

private func appendHex<Buffer: RangeReplaceableCollection>(
    _ byte: UInt8,
    into buffer: inout Buffer
) where Buffer.Element == UInt8 {
    let high = byte >> 4
    if high != 0 {
        buffer.append(hexDigit(high))
    }
    buffer.append(hexDigit(byte & 0x0F))
}

private func isValidIdentifierByte(_ byte: UInt8) -> Bool {
    (byte >= 0x41 && byte <= 0x5A)
        || (byte >= 0x61 && byte <= 0x7A)
        || (byte >= 0x30 && byte <= 0x39)
        || byte == 0x2D
        || byte == 0x5F
        || byte >= 0x80
}

func hexDigit(_ value: UInt8) -> UInt8 {
    value < 10 ? 0x30 + value : 0x61 + (value - 10)
}
