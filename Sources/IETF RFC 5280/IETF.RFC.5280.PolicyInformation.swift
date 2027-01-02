public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct PolicyInformation: Hashable {
        public var policyIdentifier: ISO.`8824`.`1`.ObjectIdentifier

        public var policyQualifiers: [IETF.RFC.`5280`.PolicyQualifierInfo]?

        public init(
            policyIdentifier: ISO.`8824`.`1`.ObjectIdentifier,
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
        self.policyQualifiers?.allSatisfy { $0.isRFC5280Conformant } ?? true
    }
}

extension IETF.RFC.`5280`.PolicyInformation: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try self.init(derEncoded: node, withIdentifier: identifier, unknown: .refused)
    }

    init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) {
        self = try unknown.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let policyIdentifier = try ISO.`8824`.`1`.ObjectIdentifier(derEncoded: &nodes)
            var policyQualifiers: [IETF.RFC.`5280`.PolicyQualifierInfo]?
            if let qualifiersNode = nodes.next(), unknown == .refused || qualifiersNode.identifier == .sequence {
                let qualifiers = try unknown.elements(of: qualifiersNode, identifier: .sequence) { node throws(ISO.`8824`.`1`.Error) in
                    try IETF.RFC.`5280`.PolicyQualifierInfo(derEncoded: node, withIdentifier: .sequence, unknown: unknown)
                }
                guard !qualifiers.isEmpty else {
                    throw ISO.`8824`.`1`.Error.invalidASN1Object(
                        reason: "policyQualifiers is SEQUENCE SIZE (1..MAX) OF PolicyQualifierInfo; got an empty sequence"
                    )
                }
                policyQualifiers = qualifiers
            }
            return Self(policyIdentifier: policyIdentifier, policyQualifiers: policyQualifiers)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try coder.serialize(self.policyIdentifier)
            if let policyQualifiers = self.policyQualifiers {
                guard !policyQualifiers.isEmpty else {
                    throw ISO.`8824`.`1`.Error.invalidASN1Object(
                        reason: "policyQualifiers is SEQUENCE SIZE (1..MAX) OF PolicyQualifierInfo; got an empty sequence"
                    )
                }
                try coder.appendConstructedNode(identifier: .sequence) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
                    for qualifier in policyQualifiers {
                        try coder.serialize(qualifier)
                    }
                }
            }
        }
    }
}
