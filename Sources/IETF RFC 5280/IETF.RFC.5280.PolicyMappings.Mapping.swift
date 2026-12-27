public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280`.PolicyMappings {
    @frozen public struct Mapping: Hashable {
        public var issuerDomainPolicy: ISO.`8824`.`1`.ObjectIdentifier

        public var subjectDomainPolicy: ISO.`8824`.`1`.ObjectIdentifier

        public init(
            issuerDomainPolicy: ISO.`8824`.`1`.ObjectIdentifier,
            subjectDomainPolicy: ISO.`8824`.`1`.ObjectIdentifier
        ) {
            self.issuerDomainPolicy = issuerDomainPolicy
            self.subjectDomainPolicy = subjectDomainPolicy
        }
    }
}

extension IETF.RFC.`5280`.PolicyMappings.Mapping {
    public var isRFC5280Conformant: Bool {
        let anyPolicy = IETF.RFC.`5280`.PolicyInformation.ID.anyPolicy
        return self.issuerDomainPolicy != anyPolicy && self.subjectDomainPolicy != anyPolicy
    }
}

extension IETF.RFC.`5280`.PolicyMappings.Mapping: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try self.init(derEncoded: node, withIdentifier: identifier, unknown: .refused)
    }

    init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) {
        self = try unknown.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let issuerDomainPolicy = try ISO.`8824`.`1`.ObjectIdentifier(derEncoded: &nodes)
            let subjectDomainPolicy = try ISO.`8824`.`1`.ObjectIdentifier(derEncoded: &nodes)
            return Self(issuerDomainPolicy: issuerDomainPolicy, subjectDomainPolicy: subjectDomainPolicy)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try coder.serialize(self.issuerDomainPolicy)
            try coder.serialize(self.subjectDomainPolicy)
        }
    }
}
