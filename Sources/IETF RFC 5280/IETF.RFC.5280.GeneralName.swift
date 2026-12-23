public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public enum GeneralName: Hashable {
        case otherName(IETF.RFC.`5280`.OtherName)
        case rfc822Name(ISO.`8824`.`1`.IA5String)
        case dNSName(ISO.`8824`.`1`.IA5String)
        case x400Address(ISO.`8825`.`1`.`Any`)
        case directoryName(IETF.RFC.`5280`.Name)
        case ediPartyName(IETF.RFC.`5280`.EDIPartyName)
        case uniformResourceIdentifier(ISO.`8824`.`1`.IA5String)
        case iPAddress(ISO.`8824`.`1`.OctetString)
        case registeredID(ISO.`8824`.`1`.ObjectIdentifier)
    }
}

extension IETF.RFC.`5280`.GeneralName {
    func isSameForm(as other: Self) -> Bool {
        switch (self, other) {
        case (.otherName, .otherName),
            (.rfc822Name, .rfc822Name),
            (.dNSName, .dNSName),
            (.x400Address, .x400Address),
            (.directoryName, .directoryName),
            (.ediPartyName, .ediPartyName),
            (.uniformResourceIdentifier, .uniformResourceIdentifier),
            (.iPAddress, .iPAddress),
            (.registeredID, .registeredID):
            true

        default:
            false
        }
    }
}

extension IETF.RFC.`5280`.GeneralName: ISO.`8825`.`1`.DER.Parseable, ISO.`8825`.`1`.DER.Serializable {
    public init(derEncoded node: ISO.`8825`.`1`.Node) throws(ISO.`8824`.`1`.Error) {
        guard node.identifier.tagClass == .contextSpecific else {
            throw ISO.`8824`.`1`.Error.unexpectedFieldType(node.identifier)
        }

        switch node.identifier.tagNumber {
        case 0:
            self = .otherName(try IETF.RFC.`5280`.OtherName(derEncoded: node, withIdentifier: node.identifier))

        case 1:
            self = .rfc822Name(try ISO.`8824`.`1`.IA5String(derEncoded: node, withIdentifier: node.identifier))

        case 2:
            self = .dNSName(try ISO.`8824`.`1`.IA5String(derEncoded: node, withIdentifier: node.identifier))

        case 3:
            self = .x400Address(ISO.`8825`.`1`.`Any`(derEncoded: node))

        case 4:
            guard case .constructed(let children) = node.content else {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "directoryName explicit tag must be constructed")
            }
            var iterator = children.makeIterator()
            guard let child = iterator.next(), iterator.next() == nil else {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "directoryName explicit tag must wrap exactly one Name")
            }
            self = .directoryName(try IETF.RFC.`5280`.Name(derEncoded: child))

        case 5:
            self = .ediPartyName(try IETF.RFC.`5280`.EDIPartyName(derEncoded: node, withIdentifier: node.identifier))

        case 6:
            self = .uniformResourceIdentifier(try ISO.`8824`.`1`.IA5String(derEncoded: node, withIdentifier: node.identifier))

        case 7:
            self = .iPAddress(try ISO.`8824`.`1`.OctetString(derEncoded: node, withIdentifier: node.identifier))

        case 8:
            self = .registeredID(try ISO.`8824`.`1`.ObjectIdentifier(derEncoded: node, withIdentifier: node.identifier))

        default:
            throw ISO.`8824`.`1`.Error.unexpectedFieldType(node.identifier)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) {
        switch self {
        case .otherName(let name):
            try name.serialize(into: &coder, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific))

        case .rfc822Name(let name):
            try name.serialize(into: &coder, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific))

        case .dNSName(let name):
            try name.serialize(into: &coder, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 2, tagClass: .contextSpecific))

        case .x400Address(let address):
            try coder.serialize(address)

        case .directoryName(let name):
            try coder.serialize(name, explicitlyTaggedWithTagNumber: 4, tagClass: .contextSpecific)

        case .ediPartyName(let name):
            try name.serialize(into: &coder, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 5, tagClass: .contextSpecific))

        case .uniformResourceIdentifier(let uri):
            try uri.serialize(into: &coder, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 6, tagClass: .contextSpecific))

        case .iPAddress(let address):
            try address.serialize(into: &coder, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 7, tagClass: .contextSpecific))

        case .registeredID(let oid):
            try oid.serialize(into: &coder, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 8, tagClass: .contextSpecific))
        }
    }
}
