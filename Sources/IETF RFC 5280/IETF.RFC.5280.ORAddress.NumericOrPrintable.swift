public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280`.ORAddress {
    @frozen public enum NumericOrPrintable: Hashable {
        case numeric(ISO.`8824`.`1`.NumericString)

        case printable(ISO.`8824`.`1`.PrintableString)
    }
}

extension IETF.RFC.`5280`.ORAddress.NumericOrPrintable: ISO.`8825`.`1`.DER.Parseable, ISO.`8825`.`1`.DER.Serializable {
    public init(derEncoded node: ISO.`8825`.`1`.Node) throws(ISO.`8824`.`1`.Error) {
        switch node.identifier {
        case ISO.`8824`.`1`.NumericString.defaultIdentifier:
            self = .numeric(try ISO.`8824`.`1`.NumericString(derEncoded: node))

        case ISO.`8824`.`1`.PrintableString.defaultIdentifier:
            self = .printable(try ISO.`8824`.`1`.PrintableString(derEncoded: node))

        default:
            throw ISO.`8824`.`1`.Error.unexpectedFieldType(node.identifier)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) {
        switch self {
        case .numeric(let value):
            try coder.serialize(value)

        case .printable(let value):
            try coder.serialize(value)
        }
    }
}

extension IETF.RFC.`5280`.ORAddress.NumericOrPrintable {
    var bytes: ArraySlice<UInt8> {
        switch self {
        case .numeric(let string): string.bytes
        case .printable(let string): string.bytes
        }
    }
}
