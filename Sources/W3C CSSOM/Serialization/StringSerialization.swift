func serializeString(_ string: String) -> String {
    var length = 2
    for byte in string.utf8 {
        switch byte {
        case 0x00...0x0F: length += 3
        case 0x10...0x1F, 0x7F: length += 4
        case 0x22, 0x5C: length += 2
        default: length += 1
        }
    }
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
                for unit in "\u{FFFD}".utf8 { append(unit) }

            case 0x01...0x1F, 0x7F:
                append(0x5C)
                if byte >= 0x10 { append(lowHexDigit(byte >> 4)) }
                append(lowHexDigit(byte))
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
