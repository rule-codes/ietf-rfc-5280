public import Cardinal
public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct BasicConstraints: Hashable {
        public var isCA: Bool

        public var pathLenConstraint: Cardinal?

        public init(isCA: Bool, pathLenConstraint: Cardinal? = nil) {
            self.isCA = isCA
            self.pathLenConstraint = pathLenConstraint
        }
    }
}

extension IETF.RFC.`5280`.BasicConstraints: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try self.init(derEncoded: node, withIdentifier: identifier, unknown: .refused)
    }

    init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) {
        self = try unknown.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let isCA = try ISO.`8825`.`1`.DER.decodeDefault(&nodes, defaultValue: false)
            let pathLenConstraint: Cardinal? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes).map {
                (value: Int) throws(ISO.`8824`.`1`.Error) -> Cardinal in
                try IETF.RFC.`5280`.cardinal(value, of: "pathLenConstraint")
            }
            return Self(isCA: isCA, pathLenConstraint: pathLenConstraint)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            if self.isCA {
                try coder.serialize(true)
            }
            if let pathLenConstraint = self.pathLenConstraint {
                try coder.serialize(IETF.RFC.`5280`.integer(pathLenConstraint, of: "pathLenConstraint"))
            }
        }
    }
}

extension IETF.RFC.`5280`.BasicConstraints {
    public static var extensionID: ISO.`8824`.`1`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.basicConstraints
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.`1`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "Expected id-ce-basicConstraints, got \(certificateExtension.extnID)")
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
