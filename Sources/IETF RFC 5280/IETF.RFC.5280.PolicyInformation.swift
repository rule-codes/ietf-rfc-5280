public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct PolicyInformation: Hashable, Sendable {
        public var policyIdentifier: ISO.`8824`.ObjectIdentifier

        public var policyQualifiers: [IETF.RFC.`5280`.PolicyQualifierInfo]?

        public init(
            policyIdentifier: ISO.`8824`.ObjectIdentifier,
            policyQualifiers: [IETF.RFC.`5280`.PolicyQualifierInfo]? = nil
        ) {
            self.policyIdentifier = policyIdentifier
            self.policyQualifiers = policyQualifiers
        }
    }
}

extension IETF.RFC.`5280`.PolicyInformation {
    public var isAnyPolicy: Bool {
        self.policyIdentifier == IETF.RFC.`5280`.PolicyInformation.ID.anyPolicy
    }

    public var isRFC5280Conformant: Bool {
        self.policyQualifiers?.allSatisfy(\.isRFC5280Conformant) ?? true
    }
}

extension IETF.RFC.`5280`.PolicyInformation: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        self = try ISO.`8825`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.Node.Collection.Iterator) throws(ISO.`8824`.Error) -> Self in
            let policyIdentifier = try ISO.`8824`.ObjectIdentifier(derEncoded: &nodes)
            var policyQualifiers: [IETF.RFC.`5280`.PolicyQualifierInfo]?
            if let qualifiersNode = nodes.next() {
                let qualifiers = try ISO.`8825`.DER.sequence(
                    of: IETF.RFC.`5280`.PolicyQualifierInfo.self,
                    identifier: .sequence,
                    rootNode: qualifiersNode
                )
                guard !qualifiers.isEmpty else {
                    throw ISO.`8824`.Error.invalidASN1Object(
                        reason: "policyQualifiers is SEQUENCE SIZE (1..MAX) OF PolicyQualifierInfo; got an empty sequence"
                    )
                }
                policyQualifiers = qualifiers
            }
            return Self(policyIdentifier: policyIdentifier, policyQualifiers: policyQualifiers)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
            try coder.serialize(self.policyIdentifier)
            if let policyQualifiers = self.policyQualifiers {
                guard !policyQualifiers.isEmpty else {
                    throw ISO.`8824`.Error.invalidASN1Object(
                        reason: "policyQualifiers is SEQUENCE SIZE (1..MAX) OF PolicyQualifierInfo; got an empty sequence"
                    )
                }
                try coder.appendConstructedNode(identifier: .sequence) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
                    for qualifier in policyQualifiers {
                        try coder.serialize(qualifier)
                    }
                }
            }
        }
    }
}
