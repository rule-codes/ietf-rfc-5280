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
            return String(decoding: Self.units(of: string.bytes, as: UInt16.self), as: UTF16.self)

        case .universalString(let string):
            guard string.bytes.count.isMultiple(of: 4) else { return nil }
            return String(decoding: Self.units(of: string.bytes, as: UInt32.self), as: UTF32.self)

        case .teletexString:
            return nil
        }
    }

    func scalars() -> [Unicode.Scalar] {
        Array((self.text ?? "").unicodeScalars)
    }

    private static func units<Unit: FixedWidthInteger>(of bytes: ArraySlice<UInt8>, as _: Unit.Type) -> [Unit] {
        let width = Unit.bitWidth / 8
        return stride(from: bytes.startIndex, to: bytes.endIndex, by: width).map { start in
            bytes[start..<(start + width)].reduce(0) { $0 << 8 | Unit($1) }
        }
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
