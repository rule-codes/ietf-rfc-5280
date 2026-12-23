public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct Extension: Hashable {
        public var extnID: ISO.`8824`.ObjectIdentifier

        public var critical: Bool

        public var extnValue: ISO.`8824`.OctetString

        public init(extnID: ISO.`8824`.ObjectIdentifier, critical: Bool, extnValue: ISO.`8824`.OctetString) {
            self.extnID = extnID
            self.critical = critical
            self.extnValue = extnValue
        }
    }
}

extension IETF.RFC.`5280`.Extension: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        self = try ISO.`8825`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.Node.Collection.Iterator) throws(ISO.`8824`.Error) -> Self in
            let extnID = try ISO.`8824`.ObjectIdentifier(derEncoded: &nodes)
            let critical = try ISO.`8825`.DER.decodeDefault(&nodes, defaultValue: false)
            let extnValue = try ISO.`8824`.OctetString(derEncoded: &nodes)
            return Self(extnID: extnID, critical: critical, extnValue: extnValue)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
            try coder.serialize(self.extnID)
            if self.critical {
                try coder.serialize(true)
            }
            try coder.serialize(self.extnValue)
        }
    }
}

extension IETF.RFC.`5280`.Extension {
    internal init<Value: ISO.`8825`.DER.Serializable>(
        _ extnID: ISO.`8824`.ObjectIdentifier,
        criticality: Criticality,
        encoding value: Value
    ) throws(Value.Failure) {
        var serializer = ISO.`8825`.DER.Serializer()
        try serializer.serialize(value)
        self.init(
            extnID: extnID,
            critical: criticality == .critical,
            extnValue: ISO.`8824`.OctetString(contentBytes: ArraySlice(serializer.serializedBytes))
        )
    }
}
