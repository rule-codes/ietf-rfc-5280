public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280`.DistributionPoint {
    @frozen public enum Name: Hashable {
        case fullName([IETF.RFC.`5280`.GeneralName])
        case nameRelativeToCRLIssuer(IETF.RFC.`5280`.RelativeDistinguishedName)
    }
}

extension IETF.RFC.`5280`.DistributionPoint.Name {
    public func fullName(relativeTo issuer: IETF.RFC.`5280`.Name) -> [IETF.RFC.`5280`.GeneralName] {
        switch self {
        case .fullName(let names):
            names

        case .nameRelativeToCRLIssuer(let fragment):
            [.directoryName(IETF.RFC.`5280`.Name(issuer.rdnSequence + [fragment]))]
        }
    }
}

extension IETF.RFC.`5280`.DistributionPoint.Name: ISO.`8825`.`1`.DER.Parseable, ISO.`8825`.`1`.DER.Serializable {
    public init(derEncoded node: ISO.`8825`.`1`.Node) throws(ISO.`8824`.`1`.Error) {
        try self.init(derEncoded: node, unknown: .refused)
    }

    static func read(_ node: ISO.`8825`.`1`.Node, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) -> Self? {
        let isKnown = node.identifier.tagClass == .contextSpecific && node.identifier.tagNumber <= 1
        guard isKnown || unknown == .refused else { return nil }
        return try Self(derEncoded: node, unknown: unknown)
    }

    init(derEncoded node: ISO.`8825`.`1`.Node, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) {
        guard node.identifier.tagClass == .contextSpecific else {
            throw ISO.`8824`.`1`.Error.unexpectedFieldType(node.identifier)
        }

        switch node.identifier.tagNumber {
        case 0:
            let names = try unknown.elements(of: node, identifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific)) { node throws(ISO.`8824`.`1`.Error) in
                try IETF.RFC.`5280`.GeneralName(derEncoded: node, unknown: unknown)
            }
            guard !names.isEmpty else {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(
                    reason: "GeneralNames is SEQUENCE SIZE (1..MAX) OF GeneralName; got an empty sequence"
                )
            }
            self = .fullName(names)

        case 1:
            self = .nameRelativeToCRLIssuer(
                try IETF.RFC.`5280`.RelativeDistinguishedName(
                    derEncoded: node,
                    withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific)
                )
            )

        default:
            throw ISO.`8824`.`1`.Error.unexpectedFieldType(node.identifier)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) {
        switch self {
        case .fullName(let names):
            guard !names.isEmpty else {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(
                    reason: "GeneralNames is SEQUENCE SIZE (1..MAX) OF GeneralName; got an empty sequence"
                )
            }
            try coder.appendConstructedNode(
                identifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific)
            ) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
                for name in names {
                    try coder.serialize(name)
                }
            }

        case .nameRelativeToCRLIssuer(let rdn):
            try rdn.serialize(
                into: &coder,
                withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific)
            )
        }
    }
}
