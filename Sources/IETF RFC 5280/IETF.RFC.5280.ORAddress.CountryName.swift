public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280`.ORAddress {
    @frozen public enum CountryName: Hashable {
        case x121DCC(ISO.`8824`.`1`.NumericString)

        case iso3166Alpha2(ISO.`8824`.`1`.PrintableString)
    }
}

extension IETF.RFC.`5280`.ORAddress.CountryName: ISO.`8825`.`1`.DER.Parseable, ISO.`8825`.`1`.DER.Serializable {
    public init(derEncoded node: ISO.`8825`.`1`.Node) throws(ISO.`8824`.`1`.Error) {
        switch node.identifier {
        case ISO.`8824`.`1`.NumericString.defaultIdentifier:
            self = .x121DCC(try ISO.`8824`.`1`.NumericString(derEncoded: node))

        case ISO.`8824`.`1`.PrintableString.defaultIdentifier:
            self = .iso3166Alpha2(try ISO.`8824`.`1`.PrintableString(derEncoded: node))

        default:
            throw ISO.`8824`.`1`.Error.unexpectedFieldType(node.identifier)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) {
        switch self {
        case .x121DCC(let value):
            try coder.serialize(value)

        case .iso3166Alpha2(let value):
            try coder.serialize(value)
        }
    }
}

extension IETF.RFC.`5280`.ORAddress.CountryName {
    public var isRFC5280Conformant: Bool {
        switch self {
        case .x121DCC(let code): code.bytes.count == 3
        case .iso3166Alpha2(let code): code.bytes.count == 2
        }
    }
}
