public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public enum DirectoryString: Hashable {
        case teletexString(ISO.`8824`.`1`.TeletexString)
        case printableString(ISO.`8824`.`1`.PrintableString)
        case universalString(ISO.`8824`.`1`.UniversalString)
        case utf8String(ISO.`8824`.`1`.UTF8String)
        case bmpString(ISO.`8824`.`1`.BMPString)
    }
}

extension IETF.RFC.`5280`.DirectoryString {
    public var isRFC5280Preferred: Bool {
        switch self {
        case .printableString, .utf8String: true
        case .teletexString, .universalString, .bmpString: false
        }
    }
}

extension IETF.RFC.`5280`.DirectoryString {
    var text: String? {
        switch self {
        case .printableString(let string):
            return String(string)

        case .utf8String(let string):
            return String(string)

        case .bmpString(let string):
            guard string.bytes.count.isMultiple(of: 2) else { return nil }
            return String(decoding: Self.units16(of: string.bytes), as: UTF16.self)

        case .universalString(let string):
            guard string.bytes.count.isMultiple(of: 4) else { return nil }
            return String(decoding: Self.units32(of: string.bytes), as: UTF32.self)

        case .teletexString:
            return nil
        }
    }

    func scalars() -> [Unicode.Scalar] {
        Array((self.text ?? "").unicodeScalars)
    }

    private static func units16(of bytes: ArraySlice<UInt8>) -> [UInt16] {
        var units: [UInt16] = []
        units.reserveCapacity(bytes.count / 2)
        var octets = bytes.makeIterator()
        while let high = octets.next(), let low = octets.next() {
            units.append(UInt16(high) << 8 | UInt16(low))
        }
        return units
    }

    private static func units32(of bytes: ArraySlice<UInt8>) -> [UInt32] {
        var units: [UInt32] = []
        units.reserveCapacity(bytes.count / 4)
        var octets = bytes.makeIterator()
        while let first = octets.next(), let second = octets.next(), let third = octets.next(), let fourth = octets.next() {
            units.append(UInt32(first) << 24 | UInt32(second) << 16 | UInt32(third) << 8 | UInt32(fourth))
        }
        return units
    }
}

extension IETF.RFC.`5280`.DirectoryString: ISO.`8825`.`1`.DER.Parseable, ISO.`8825`.`1`.DER.Serializable {
    public init(derEncoded node: ISO.`8825`.`1`.Node) throws(ISO.`8824`.`1`.Error) {
        switch node.identifier {
        case ISO.`8824`.`1`.TeletexString.defaultIdentifier:
            self = .teletexString(try ISO.`8824`.`1`.TeletexString(derEncoded: node))

        case ISO.`8824`.`1`.PrintableString.defaultIdentifier:
            self = .printableString(try ISO.`8824`.`1`.PrintableString(derEncoded: node))

        case ISO.`8824`.`1`.UniversalString.defaultIdentifier:
            self = .universalString(try ISO.`8824`.`1`.UniversalString(derEncoded: node))

        case ISO.`8824`.`1`.UTF8String.defaultIdentifier:
            self = .utf8String(try ISO.`8824`.`1`.UTF8String(derEncoded: node))

        case ISO.`8824`.`1`.BMPString.defaultIdentifier:
            self = .bmpString(try ISO.`8824`.`1`.BMPString(derEncoded: node))

        default:
            throw ISO.`8824`.`1`.Error.unexpectedFieldType(node.identifier)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) {
        switch self {
        case .teletexString(let string):
            try coder.serialize(string)

        case .printableString(let string):
            try coder.serialize(string)

        case .universalString(let string):
            try coder.serialize(string)

        case .utf8String(let string):
            try coder.serialize(string)

        case .bmpString(let string):
            try coder.serialize(string)
        }
    }
}
