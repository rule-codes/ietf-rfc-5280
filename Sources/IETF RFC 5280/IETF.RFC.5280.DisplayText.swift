public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public enum DisplayText: Hashable {
        case ia5String(ISO.`8824`.`1`.IA5String)
        case visibleString(ISO.`8824`.`1`.VisibleString)
        case bmpString(ISO.`8824`.`1`.BMPString)
        case utf8String(ISO.`8824`.`1`.UTF8String)
    }
}

extension IETF.RFC.`5280`.DisplayText {
    public var contentBytes: ArraySlice<UInt8> {
        switch self {
        case .ia5String(let text): text.bytes
        case .visibleString(let text): text.bytes
        case .bmpString(let text): text.bytes
        case .utf8String(let text): text.bytes
        }
    }

    public var isRFC5280Conformant: Bool {
        let text: IETF.RFC.`5280`.DirectoryString
        switch self {
        case .ia5String:
            return false

        case .visibleString(let string):
            text = .utf8String(ISO.`8824`.`1`.UTF8String(String(string)))

        case .utf8String(let string):
            text = .utf8String(string)

        case .bmpString(let string):
            text = .bmpString(string)
        }
        let characters = text.scalars()
        return (1...200).contains(characters.count) && !characters.contains { $0.properties.generalCategory == .control }
    }

    public var isRFC5280Preferred: Bool {
        if case .utf8String = self { return true }
        return false
    }
}

extension IETF.RFC.`5280`.DisplayText: ISO.`8825`.`1`.DER.Parseable, ISO.`8825`.`1`.DER.Serializable {
    public init(derEncoded node: ISO.`8825`.`1`.Node) throws(ISO.`8824`.`1`.Error) {
        switch node.identifier {
        case ISO.`8824`.`1`.IA5String.defaultIdentifier:
            self = .ia5String(try ISO.`8824`.`1`.IA5String(derEncoded: node))

        case ISO.`8824`.`1`.VisibleString.defaultIdentifier:
            self = .visibleString(try ISO.`8824`.`1`.VisibleString(derEncoded: node))

        case ISO.`8824`.`1`.BMPString.defaultIdentifier:
            self = .bmpString(try ISO.`8824`.`1`.BMPString(derEncoded: node))

        case ISO.`8824`.`1`.UTF8String.defaultIdentifier:
            self = .utf8String(try ISO.`8824`.`1`.UTF8String(derEncoded: node))

        default:
            throw ISO.`8824`.`1`.Error.unexpectedFieldType(node.identifier)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) {
        switch self {
        case .ia5String(let text):
            try coder.serialize(text)

        case .visibleString(let text):
            try coder.serialize(text)

        case .bmpString(let text):
            try coder.serialize(text)

        case .utf8String(let text):
            try coder.serialize(text)
        }
    }
}
