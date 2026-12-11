public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280`.PolicyMappings {
    @frozen public struct Mapping: Hashable, Sendable {
        public var issuerDomainPolicy: ISO.`8824`.ObjectIdentifier

        public var subjectDomainPolicy: ISO.`8824`.ObjectIdentifier

        public init(
            issuerDomainPolicy: ISO.`8824`.ObjectIdentifier,
            subjectDomainPolicy: ISO.`8824`.ObjectIdentifier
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

extension IETF.RFC.`5280`.PolicyMappings.Mapping: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        self = try ISO.`8825`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.Node.Collection.Iterator) throws(ISO.`8824`.Error) -> Self in
            let issuerDomainPolicy = try ISO.`8824`.ObjectIdentifier(derEncoded: &nodes)
            let subjectDomainPolicy = try ISO.`8824`.ObjectIdentifier(derEncoded: &nodes)
            return Self(issuerDomainPolicy: issuerDomainPolicy, subjectDomainPolicy: subjectDomainPolicy)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
            try coder.serialize(self.issuerDomainPolicy)
            try coder.serialize(self.subjectDomainPolicy)
        }
    }
}
