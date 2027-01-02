public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct PolicyMappings: Hashable {
        public var mappings: [IETF.RFC.`5280`.PolicyMappings.Mapping]

        public init(_ mappings: [IETF.RFC.`5280`.PolicyMappings.Mapping]) {
            self.mappings = mappings
        }
    }
}

extension IETF.RFC.`5280`.PolicyMappings {
    public var isRFC5280Conformant: Bool {
        self.mappings.allSatisfy { $0.isRFC5280Conformant }
    }
}

extension IETF.RFC.`5280`.PolicyMappings: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try self.init(derEncoded: node, withIdentifier: identifier, unknown: .refused)
    }

    init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) {
        let mappings = try unknown.elements(of: node, identifier: identifier) { node throws(ISO.`8824`.`1`.Error) in
            try IETF.RFC.`5280`.PolicyMappings.Mapping(derEncoded: node, withIdentifier: .sequence, unknown: unknown)
        }
        guard !mappings.isEmpty else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(
                reason: "PolicyMappings is SEQUENCE SIZE (1..MAX); got an empty sequence"
            )
        }
        self.mappings = mappings
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        guard !self.mappings.isEmpty else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(
                reason: "PolicyMappings is SEQUENCE SIZE (1..MAX); got an empty sequence"
            )
        }
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            for mapping in self.mappings {
                try coder.serialize(mapping)
            }
        }
    }
}

extension IETF.RFC.`5280`.PolicyMappings {
    public static var extensionID: ISO.`8824`.`1`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.policyMappings
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.`1`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "Expected id-ce-policyMappings, got \(certificateExtension.extnID)")
        }
        self = try Self(
            derEncoded: try ISO.`8825`.`1`.DER.parse(certificateExtension.extnValue.bytes),
            withIdentifier: Self.defaultIdentifier,
            unknown: IETF.RFC.`5280`.UnknownElements(certificateExtension)
        )
    }

    public func makeExtension(criticality: IETF.RFC.`5280`.Extension.Criticality = .critical) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Extension {
        try IETF.RFC.`5280`.Extension(Self.extensionID, criticality: criticality, encoding: self)
    }
}
