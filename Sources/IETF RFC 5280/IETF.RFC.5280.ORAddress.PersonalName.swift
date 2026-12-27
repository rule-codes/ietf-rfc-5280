public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280`.ORAddress {
    @frozen public struct PersonalName<Text: Hashable & ISO.`8825`.`1`.DER.ImplicitlyTaggable>: Hashable {
        public var surname: Text

        public var givenName: Text?

        public var initials: Text?

        public var generationQualifier: Text?

        public init(
            surname: Text,
            givenName: Text? = nil,
            initials: Text? = nil,
            generationQualifier: Text? = nil
        ) {
            self.surname = surname
            self.givenName = givenName
            self.initials = initials
            self.generationQualifier = generationQualifier
        }
    }
}

extension IETF.RFC.`5280`.ORAddress.PersonalName: ISO.`8825`.`1`.DER.ImplicitlyTaggable where Text.ASN1Failure == ISO.`8824`.`1`.Error {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .set
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self = try ISO.`8825`.`1`.DER.set(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let surname: Text? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tag: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific))
            guard let surname else {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "PersonalName is missing its surname")
            }
            let given: Text? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tag: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific))
            let initials: Text? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tag: ISO.`8824`.`1`.Identifier(tagWithNumber: 2, tagClass: .contextSpecific))
            let qualifier: Text? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tag: ISO.`8824`.`1`.Identifier(tagWithNumber: 3, tagClass: .contextSpecific))
            return Self(surname: surname, givenName: given, initials: initials, generationQualifier: qualifier)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try self.surname.serialize(into: &coder, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific))
            try coder.serializeOptionalImplicitlyTagged(self.givenName, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific))
            try coder.serializeOptionalImplicitlyTagged(self.initials, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 2, tagClass: .contextSpecific))
            try coder.serializeOptionalImplicitlyTagged(self.generationQualifier, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 3, tagClass: .contextSpecific))
        }
    }
}

extension IETF.RFC.`5280`.ORAddress.PersonalName where Text == ISO.`8824`.`1`.PrintableString {
    public var isRFC5280Conformant: Bool {
        IETF.RFC.`5280`.ORAddress.holds(self.surname.bytes, 1...40)
            && IETF.RFC.`5280`.ORAddress.holds(self.givenName?.bytes, 1...16)
            && IETF.RFC.`5280`.ORAddress.holds(self.initials?.bytes, 1...5)
            && IETF.RFC.`5280`.ORAddress.holds(self.generationQualifier?.bytes, 1...3)
    }
}

extension IETF.RFC.`5280`.ORAddress.PersonalName where Text == ISO.`8824`.`1`.TeletexString {
    public var isRFC5280Conformant: Bool {
        IETF.RFC.`5280`.ORAddress.holds(self.surname.bytes, 1...40)
            && IETF.RFC.`5280`.ORAddress.holds(self.givenName?.bytes, 1...16)
            && IETF.RFC.`5280`.ORAddress.holds(self.initials?.bytes, 1...5)
            && IETF.RFC.`5280`.ORAddress.holds(self.generationQualifier?.bytes, 1...3)
    }
}

extension IETF.RFC.`5280`.ORAddress.PersonalName: ISO.`8825`.`1`.DER.Parseable where Text.ASN1Failure == ISO.`8824`.`1`.Error {}

extension IETF.RFC.`5280`.ORAddress.PersonalName: ISO.`8825`.`1`.DER.Serializable where Text.ASN1Failure == ISO.`8824`.`1`.Error {}

extension IETF.RFC.`5280`.ORAddress.PersonalName: Sendable where Text: Sendable {}
