public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280`.TBSCertList {
    @frozen public struct RevokedCertificate: Hashable {
        public var userCertificate: IETF.RFC.`5280`.Certificate.SerialNumber

        public var revocationDate: IETF.RFC.`5280`.Time

        public var crlEntryExtensions: [IETF.RFC.`5280`.Extension]

        public init(
            userCertificate: IETF.RFC.`5280`.Certificate.SerialNumber,
            revocationDate: IETF.RFC.`5280`.Time,
            crlEntryExtensions: [IETF.RFC.`5280`.Extension] = []
        ) {
            self.userCertificate = userCertificate
            self.revocationDate = revocationDate
            self.crlEntryExtensions = crlEntryExtensions
        }
    }
}

extension IETF.RFC.`5280`.TBSCertList.RevokedCertificate: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self = try ISO.`8825`.`1`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let userCertificate = try IETF.RFC.`5280`.Certificate.SerialNumber(derEncoded: &nodes)
            let revocationDate = try IETF.RFC.`5280`.Time(derEncoded: &nodes)
            var crlEntryExtensions: [IETF.RFC.`5280`.Extension] = []
            if let extensionsNode = nodes.next() {
                crlEntryExtensions = try ISO.`8825`.`1`.DER.sequence(
                    of: IETF.RFC.`5280`.Extension.self,
                    identifier: .sequence,
                    rootNode: extensionsNode
                )
                guard !crlEntryExtensions.isEmpty else {
                    throw ISO.`8824`.`1`.Error.invalidASN1Object(
                        reason: "Extensions is SEQUENCE SIZE (1..MAX); an empty list must be encoded as an absent field"
                    )
                }
            }
            return Self(
                userCertificate: userCertificate,
                revocationDate: revocationDate,
                crlEntryExtensions: crlEntryExtensions
            )
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try coder.serialize(self.userCertificate)
            try coder.serialize(self.revocationDate)
            if !self.crlEntryExtensions.isEmpty {
                try coder.appendConstructedNode(identifier: .sequence) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
                    for entryExtension in self.crlEntryExtensions {
                        try coder.serialize(entryExtension)
                    }
                }
            }
        }
    }
}
