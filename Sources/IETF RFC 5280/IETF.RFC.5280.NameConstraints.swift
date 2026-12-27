public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct NameConstraints: Hashable {
        public var permittedSubtrees: [IETF.RFC.`5280`.GeneralSubtree]?

        public var excludedSubtrees: [IETF.RFC.`5280`.GeneralSubtree]?

        public init(permittedSubtrees: [IETF.RFC.`5280`.GeneralSubtree]? = nil, excludedSubtrees: [IETF.RFC.`5280`.GeneralSubtree]? = nil) {
            self.permittedSubtrees = permittedSubtrees
            self.excludedSubtrees = excludedSubtrees
        }
    }
}

extension IETF.RFC.`5280`.NameConstraints {
    public var isRFC5280Conformant: Bool {
        let subtrees = (self.permittedSubtrees ?? []) + (self.excludedSubtrees ?? [])
        return subtrees.allSatisfy { $0.isRFC5280Conformant && $0.base.isAllowedAsConstraint }
    }
}

extension IETF.RFC.`5280`.NameConstraints {
    public func permits(_ name: IETF.RFC.`5280`.GeneralName) -> Bool {
        guard let permitted = self.permittedSubtrees else { return true }
        let isConstrained = permitted.contains { $0.constrains(name) }
        return !isConstrained || permitted.contains { $0.contains(name) }
    }

    public func excludes(_ name: IETF.RFC.`5280`.GeneralName) -> Bool {
        self.excludedSubtrees?.contains { $0.overlaps(name) } ?? false
    }
}

extension IETF.RFC.`5280`.NameConstraints: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try self.init(derEncoded: node, withIdentifier: identifier, unknown: .refused)
    }

    init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) {
        self = try unknown.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let permittedSubtrees = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tagNumber: 0, tagClass: .contextSpecific) {
                (node: ISO.`8825`.`1`.Node) throws(ISO.`8824`.`1`.Error) -> [IETF.RFC.`5280`.GeneralSubtree] in
                try unknown.elements(of: node, identifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific)) { node throws(ISO.`8824`.`1`.Error) in
                    try IETF.RFC.`5280`.GeneralSubtree(derEncoded: node, withIdentifier: .sequence, unknown: unknown)
                }
            }
            let excludedSubtrees = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tagNumber: 1, tagClass: .contextSpecific) {
                (node: ISO.`8825`.`1`.Node) throws(ISO.`8824`.`1`.Error) -> [IETF.RFC.`5280`.GeneralSubtree] in
                try unknown.elements(of: node, identifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific)) { node throws(ISO.`8824`.`1`.Error) in
                    try IETF.RFC.`5280`.GeneralSubtree(derEncoded: node, withIdentifier: .sequence, unknown: unknown)
                }
            }
            guard permittedSubtrees != nil || excludedSubtrees != nil else {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "NameConstraints must contain at least one of permittedSubtrees and excludedSubtrees")
            }
            guard permittedSubtrees.map({ !$0.isEmpty }) ?? true, excludedSubtrees.map({ !$0.isEmpty }) ?? true else {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "GeneralSubtrees is SEQUENCE SIZE (1..MAX) OF GeneralSubtree; got an empty sequence")
            }
            return Self(permittedSubtrees: permittedSubtrees, excludedSubtrees: excludedSubtrees)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        guard self.permittedSubtrees != nil || self.excludedSubtrees != nil else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "NameConstraints must contain at least one of permittedSubtrees and excludedSubtrees")
        }
        guard self.permittedSubtrees.map({ !$0.isEmpty }) ?? true, self.excludedSubtrees.map({ !$0.isEmpty }) ?? true else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "GeneralSubtrees is SEQUENCE SIZE (1..MAX) OF GeneralSubtree; got an empty sequence")
        }
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            if let permittedSubtrees = self.permittedSubtrees {
                try coder.appendConstructedNode(identifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific)) {
                    (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
                    for subtree in permittedSubtrees {
                        try coder.serialize(subtree)
                    }
                }
            }
            if let excludedSubtrees = self.excludedSubtrees {
                try coder.appendConstructedNode(identifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific)) {
                    (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
                    for subtree in excludedSubtrees {
                        try coder.serialize(subtree)
                    }
                }
            }
        }
    }
}

extension IETF.RFC.`5280`.NameConstraints {
    public static var extensionID: ISO.`8824`.`1`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.nameConstraints
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.`1`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "Expected id-ce-nameConstraints, got \(certificateExtension.extnID)")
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
