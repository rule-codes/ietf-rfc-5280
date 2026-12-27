public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280`.ORAddress {
    @frozen public enum ExtendedNetworkAddress: Hashable {
        case e163(number: ISO.`8824`.`1`.NumericString, subAddress: ISO.`8824`.`1`.NumericString?)

        case presentation(IETF.RFC.`5280`.ORAddress.PresentationAddress)
    }
}

extension IETF.RFC.`5280`.ORAddress.ExtendedNetworkAddress: ISO.`8825`.`1`.DER.Parseable, ISO.`8825`.`1`.DER.Serializable {
    public init(derEncoded node: ISO.`8825`.`1`.Node) throws(ISO.`8824`.`1`.Error) {
        switch node.identifier {
        case .sequence:
            self = try ISO.`8825`.`1`.DER.sequence(node, identifier: .sequence) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
                let number: ISO.`8824`.`1`.NumericString? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tag: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific))
                guard let number else {
                    throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "An e163-4-address is missing its number")
                }
                let subAddress: ISO.`8824`.`1`.NumericString? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tag: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific))
                return .e163(number: number, subAddress: subAddress)
            }

        case ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific):
            self = .presentation(try IETF.RFC.`5280`.ORAddress.PresentationAddress(derEncoded: node, withIdentifier: node.identifier))

        default:
            throw ISO.`8824`.`1`.Error.unexpectedFieldType(node.identifier)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) {
        switch self {
        case .e163(let number, let subAddress):
            try coder.appendConstructedNode(identifier: .sequence) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
                try number.serialize(into: &coder, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific))
                try coder.serializeOptionalImplicitlyTagged(subAddress, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific))
            }

        case .presentation(let address):
            try address.serialize(into: &coder, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific))
        }
    }
}

extension IETF.RFC.`5280`.ORAddress.ExtendedNetworkAddress {
    public var isRFC5280Conformant: Bool {
        switch self {
        case .e163(let number, let subAddress):
            (1...15).contains(number.bytes.count) && IETF.RFC.`5280`.ORAddress.holds(subAddress?.bytes, 1...40)

        case .presentation(let address):
            !address.networkAddresses.isEmpty
        }
    }
}
