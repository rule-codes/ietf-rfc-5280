public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280`.ORAddress {
    @frozen public struct StandardAttributes: Hashable {
        public var countryName: IETF.RFC.`5280`.ORAddress.CountryName?

        public var administrationDomainName: IETF.RFC.`5280`.ORAddress.NumericOrPrintable?

        public var networkAddress: ISO.`8824`.`1`.NumericString?

        public var terminalIdentifier: ISO.`8824`.`1`.PrintableString?

        public var privateDomainName: IETF.RFC.`5280`.ORAddress.NumericOrPrintable?

        public var organizationName: ISO.`8824`.`1`.PrintableString?

        public var numericUserIdentifier: ISO.`8824`.`1`.NumericString?

        public var personalName: IETF.RFC.`5280`.ORAddress.PersonalName<ISO.`8824`.`1`.PrintableString>?

        public var organizationalUnitNames: [ISO.`8824`.`1`.PrintableString]?

        public init(
            countryName: IETF.RFC.`5280`.ORAddress.CountryName? = nil,
            administrationDomainName: IETF.RFC.`5280`.ORAddress.NumericOrPrintable? = nil,
            networkAddress: ISO.`8824`.`1`.NumericString? = nil,
            terminalIdentifier: ISO.`8824`.`1`.PrintableString? = nil,
            privateDomainName: IETF.RFC.`5280`.ORAddress.NumericOrPrintable? = nil,
            organizationName: ISO.`8824`.`1`.PrintableString? = nil,
            numericUserIdentifier: ISO.`8824`.`1`.NumericString? = nil,
            personalName: IETF.RFC.`5280`.ORAddress.PersonalName<ISO.`8824`.`1`.PrintableString>? = nil,
            organizationalUnitNames: [ISO.`8824`.`1`.PrintableString]? = nil
        ) {
            self.countryName = countryName
            self.administrationDomainName = administrationDomainName
            self.networkAddress = networkAddress
            self.terminalIdentifier = terminalIdentifier
            self.privateDomainName = privateDomainName
            self.organizationName = organizationName
            self.numericUserIdentifier = numericUserIdentifier
            self.personalName = personalName
            self.organizationalUnitNames = organizationalUnitNames
        }
    }
}

extension IETF.RFC.`5280`.ORAddress.StandardAttributes: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self = try ISO.`8825`.`1`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let country = try ISO.`8825`.`1`.DER.optionalExplicitlyTagged(&nodes, tagNumber: 1, tagClass: .application) { node throws(ISO.`8824`.`1`.Error) in
                try IETF.RFC.`5280`.ORAddress.CountryName(derEncoded: node)
            }
            let administration = try ISO.`8825`.`1`.DER.optionalExplicitlyTagged(&nodes, tagNumber: 2, tagClass: .application) { node throws(ISO.`8824`.`1`.Error) in
                try IETF.RFC.`5280`.ORAddress.NumericOrPrintable(derEncoded: node)
            }
            let network: ISO.`8824`.`1`.NumericString? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tag: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific))
            let terminal: ISO.`8824`.`1`.PrintableString? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tag: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific))
            let privateDomain = try ISO.`8825`.`1`.DER.optionalExplicitlyTagged(&nodes, tagNumber: 2, tagClass: .contextSpecific) { node throws(ISO.`8824`.`1`.Error) in
                try IETF.RFC.`5280`.ORAddress.NumericOrPrintable(derEncoded: node)
            }
            let organization: ISO.`8824`.`1`.PrintableString? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tag: ISO.`8824`.`1`.Identifier(tagWithNumber: 3, tagClass: .contextSpecific))
            let numericUser: ISO.`8824`.`1`.NumericString? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tag: ISO.`8824`.`1`.Identifier(tagWithNumber: 4, tagClass: .contextSpecific))
            let personal: IETF.RFC.`5280`.ORAddress.PersonalName<ISO.`8824`.`1`.PrintableString>? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(
                &nodes,
                tag: ISO.`8824`.`1`.Identifier(tagWithNumber: 5, tagClass: .contextSpecific)
            )
            let units = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tagNumber: 6, tagClass: .contextSpecific) { node throws(ISO.`8824`.`1`.Error) in
                try ISO.`8825`.`1`.DER.sequence(of: ISO.`8824`.`1`.PrintableString.self, identifier: node.identifier, rootNode: node)
            }
            return Self(
                countryName: country,
                administrationDomainName: administration,
                networkAddress: network,
                terminalIdentifier: terminal,
                privateDomainName: privateDomain,
                organizationName: organization,
                numericUserIdentifier: numericUser,
                personalName: personal,
                organizationalUnitNames: units
            )
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            if let countryName = self.countryName {
                try coder.serialize(countryName, explicitlyTaggedWithTagNumber: 1, tagClass: .application)
            }
            if let administrationDomainName = self.administrationDomainName {
                try coder.serialize(administrationDomainName, explicitlyTaggedWithTagNumber: 2, tagClass: .application)
            }
            try coder.serializeOptionalImplicitlyTagged(self.networkAddress, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific))
            try coder.serializeOptionalImplicitlyTagged(self.terminalIdentifier, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific))
            if let privateDomainName = self.privateDomainName {
                try coder.serialize(privateDomainName, explicitlyTaggedWithTagNumber: 2, tagClass: .contextSpecific)
            }
            try coder.serializeOptionalImplicitlyTagged(self.organizationName, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 3, tagClass: .contextSpecific))
            try coder.serializeOptionalImplicitlyTagged(self.numericUserIdentifier, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 4, tagClass: .contextSpecific))
            try coder.serializeOptionalImplicitlyTagged(self.personalName, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 5, tagClass: .contextSpecific))
            if let organizationalUnitNames = self.organizationalUnitNames {
                try coder.serializeSequenceOf(organizationalUnitNames, identifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 6, tagClass: .contextSpecific))
            }
        }
    }
}

extension IETF.RFC.`5280`.ORAddress.StandardAttributes {
    public var isRFC5280Conformant: Bool {
        (self.countryName?.isRFC5280Conformant ?? true)
            && IETF.RFC.`5280`.ORAddress.holds(self.administrationDomainName?.bytes, 0...16)
            && IETF.RFC.`5280`.ORAddress.holds(self.networkAddress?.bytes, 1...16)
            && IETF.RFC.`5280`.ORAddress.holds(self.terminalIdentifier?.bytes, 1...24)
            && IETF.RFC.`5280`.ORAddress.holds(self.privateDomainName?.bytes, 1...16)
            && IETF.RFC.`5280`.ORAddress.holds(self.organizationName?.bytes, 1...64)
            && IETF.RFC.`5280`.ORAddress.holds(self.numericUserIdentifier?.bytes, 1...32)
            && (self.personalName?.isRFC5280Conformant ?? true)
            && self.organizationalUnitNames.map { (1...4).contains($0.count) && $0.allSatisfy { (1...32).contains($0.bytes.count) } } ?? true
    }
}
