func serializeString(_ string: String) -> String {
    var length = 2
    for byte in string.utf8 { length += escapedLength(byte) }
    return String(unsafeUninitializedCapacity: length) { memory in
        var count = 0
        func append(_ byte: UInt8) {
            unsafe memory[count] = byte
            count += 1
        }
        append(0x22)
        for byte in string.utf8 {
            switch byte {
            case 0x00:
                append(0xEF)
                append(0xBF)
                append(0xBD)

            case 0x01...0x1F, 0x7F:
                append(0x5C)
                if byte >= 0x10 { append(hexDigit(byte >> 4)) }
                append(hexDigit(byte & 0x0F))
                append(0x20)

            case 0x22, 0x5C:
                append(0x5C)
                append(byte)

            default:
                append(byte)
            }
        }
        append(0x22)
        return count
    }
}

private func escapedLength(_ byte: UInt8) -> Int {
    switch byte {
    case 0x00: 3
    case 0x01...0x0F: 3
    case 0x10...0x1F, 0x7F: 4
    case 0x22, 0x5C: 2
    default: 1
    }
}
