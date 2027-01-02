public import Cardinal
public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280`.ORAddress {
    @frozen public enum ExtensionAttribute: Hashable {
        case commonName(ISO.`8824`.`1`.PrintableString)

        case teletexCommonName(ISO.`8824`.`1`.TeletexString)

        case teletexOrganizationName(ISO.`8824`.`1`.TeletexString)

        case teletexPersonalName(IETF.RFC.`5280`.ORAddress.PersonalName<ISO.`8824`.`1`.TeletexString>)

        case teletexOrganizationalUnitNames([ISO.`8824`.`1`.TeletexString])

        case teletexDomainDefinedAttributes([IETF.RFC.`5280`.ORAddress.DomainDefinedAttribute<ISO.`8824`.`1`.TeletexString>])

        case pdsName(ISO.`8824`.`1`.PrintableString)

        case physicalDeliveryCountryName(IETF.RFC.`5280`.ORAddress.CountryName)

        case postalCode(IETF.RFC.`5280`.ORAddress.NumericOrPrintable)

        case unformattedPostalAddress(IETF.RFC.`5280`.ORAddress.UnformattedPostalAddress)

        case extendedNetworkAddress(IETF.RFC.`5280`.ORAddress.ExtendedNetworkAddress)

        case terminalType(IETF.RFC.`5280`.ORAddress.TerminalType)

        case postal(IETF.RFC.`5280`.ORAddress.PostalAttribute, IETF.RFC.`5280`.ORAddress.PDSParameter)

        case other(type: Cardinal, value: ISO.`8825`.`1`.`Any`)
    }
}

extension IETF.RFC.`5280`.ORAddress.ExtensionAttribute {
    private var typeNumber: Int {
        get throws(ISO.`8824`.`1`.Error) {
            switch self {
            case .commonName: 1
            case .teletexCommonName: 2
            case .teletexOrganizationName: 3
            case .teletexPersonalName: 4
            case .teletexOrganizationalUnitNames: 5
            case .teletexDomainDefinedAttributes: 6
            case .pdsName: 7
            case .physicalDeliveryCountryName: 8
            case .postalCode: 9
            case .unformattedPostalAddress: 16
            case .extendedNetworkAddress: 22
            case .terminalType: 23
            case .postal(let attribute, _): attribute.typeNumber
            case .other(let type, _): try IETF.RFC.`5280`.integer(type, of: "extension-attribute-type")
            }
        }
    }

    private static func value(of type: Int, from node: ISO.`8825`.`1`.Node) throws(ISO.`8824`.`1`.Error) -> Self {
        if let attribute = IETF.RFC.`5280`.ORAddress.PostalAttribute(rawValue: type) {
            return .postal(attribute, try IETF.RFC.`5280`.ORAddress.PDSParameter(derEncoded: node))
        }
        switch type {
        case 1:
            return .commonName(try ISO.`8824`.`1`.PrintableString(derEncoded: node))

        case 2:
            return .teletexCommonName(try ISO.`8824`.`1`.TeletexString(derEncoded: node))

        case 3:
            return .teletexOrganizationName(try ISO.`8824`.`1`.TeletexString(derEncoded: node))

        case 4:
            return .teletexPersonalName(try IETF.RFC.`5280`.ORAddress.PersonalName<ISO.`8824`.`1`.TeletexString>(derEncoded: node))

        case 5:
            return .teletexOrganizationalUnitNames(try ISO.`8825`.`1`.DER.sequence(of: ISO.`8824`.`1`.TeletexString.self, identifier: .sequence, rootNode: node))

        case 6:
            return .teletexDomainDefinedAttributes(
                try ISO.`8825`.`1`.DER.sequence(of: IETF.RFC.`5280`.ORAddress.DomainDefinedAttribute<ISO.`8824`.`1`.TeletexString>.self, identifier: .sequence, rootNode: node)
            )

        case 7:
            return .pdsName(try ISO.`8824`.`1`.PrintableString(derEncoded: node))

        case 8:
            return .physicalDeliveryCountryName(try IETF.RFC.`5280`.ORAddress.CountryName(derEncoded: node))

        case 9:
            return .postalCode(try IETF.RFC.`5280`.ORAddress.NumericOrPrintable(derEncoded: node))

        case 16:
            return .unformattedPostalAddress(try IETF.RFC.`5280`.ORAddress.UnformattedPostalAddress(derEncoded: node))

        case 22:
            return .extendedNetworkAddress(try IETF.RFC.`5280`.ORAddress.ExtendedNetworkAddress(derEncoded: node))

        case 23:
            return .terminalType(try IETF.RFC.`5280`.ORAddress.TerminalType(derEncoded: node))

        default:
            return .other(type: try IETF.RFC.`5280`.cardinal(type, of: "extension-attribute-type"), value: ISO.`8825`.`1`.`Any`(derEncoded: node))
        }
    }

    private func serialize(value coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) {
        switch self {
        case .commonName(let value):
            try coder.serialize(value)

        case .teletexCommonName(let value):
            try coder.serialize(value)

        case .teletexOrganizationName(let value):
            try coder.serialize(value)

        case .teletexPersonalName(let value):
            try coder.serialize(value)

        case .teletexOrganizationalUnitNames(let value):
            try coder.serializeSequenceOf(value)

        case .teletexDomainDefinedAttributes(let value):
            try coder.serializeSequenceOf(value)

        case .pdsName(let value):
            try coder.serialize(value)

        case .physicalDeliveryCountryName(let value):
            try coder.serialize(value)

        case .postalCode(let value):
            try coder.serialize(value)

        case .unformattedPostalAddress(let value):
            try coder.serialize(value)

        case .extendedNetworkAddress(let value):
            try coder.serialize(value)

        case .terminalType(let value):
            try coder.serialize(value)

        case .postal(_, let value):
            try coder.serialize(value)

        case .other(_, let value):
            try coder.serialize(value)
        }
    }
}

extension IETF.RFC.`5280`.ORAddress.ExtensionAttribute: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self = try ISO.`8825`.`1`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let type: Int? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tag: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific))
            guard let type else {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "ExtensionAttribute is missing its type")
            }
            return try ISO.`8825`.`1`.DER.explicitlyTagged(&nodes, tagNumber: 1, tagClass: .contextSpecific) { node throws(ISO.`8824`.`1`.Error) -> Self in
                try Self.value(of: type, from: node)
            }
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try self.typeNumber.serialize(into: &coder, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific))
            try coder.serialize(explicitlyTaggedWithTagNumber: 1, tagClass: .contextSpecific) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
                try self.serialize(value: &coder)
            }
        }
    }
}

extension IETF.RFC.`5280`.ORAddress.ExtensionAttribute {
    public var isRFC5280Conformant: Bool {
        switch self {
        case .commonName(let name): (1...64).contains(name.bytes.count)
        case .teletexCommonName(let name): (1...64).contains(name.bytes.count)
        case .teletexOrganizationName(let name): (1...64).contains(name.bytes.count)
        case .teletexPersonalName(let name): name.isRFC5280Conformant
        case .teletexOrganizationalUnitNames(let names): (1...4).contains(names.count) && names.allSatisfy { (1...32).contains($0.bytes.count) }
        case .teletexDomainDefinedAttributes(let attributes): (1...4).contains(attributes.count) && attributes.allSatisfy { $0.isRFC5280Conformant }
        case .pdsName(let name): (1...16).contains(name.bytes.count)
        case .physicalDeliveryCountryName(let name): name.isRFC5280Conformant
        case .postalCode(let code): (1...16).contains(code.bytes.count)
        case .unformattedPostalAddress(let address): address.isRFC5280Conformant
        case .extendedNetworkAddress(let address): address.isRFC5280Conformant
        case .terminalType(let terminal): terminal.number <= 256
        case .postal(_, let parameter): parameter.isRFC5280Conformant
        case .other(let type, _): type <= 256
        }
    }
}
