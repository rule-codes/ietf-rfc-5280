public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct CertificateList: Hashable {
        public var tbsCertList: IETF.RFC.`5280`.TBSCertList

        public var signatureAlgorithm: IETF.RFC.`5280`.AlgorithmIdentifier

        public var signatureValue: ISO.`8824`.`1`.BitString

        public init(
            tbsCertList: IETF.RFC.`5280`.TBSCertList,
            signatureAlgorithm: IETF.RFC.`5280`.AlgorithmIdentifier,
            signatureValue: ISO.`8824`.`1`.BitString
        ) {
            self.tbsCertList = tbsCertList
            self.signatureAlgorithm = signatureAlgorithm
            self.signatureValue = signatureValue
        }
    }
}

extension IETF.RFC.`5280`.CertificateList {
    public var hasConsistentSignatureAlgorithm: Bool {
        self.signatureAlgorithm == self.tbsCertList.signature
    }
}

extension IETF.RFC.`5280`.CertificateList: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self = try ISO.`8825`.`1`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let tbsCertList = try IETF.RFC.`5280`.TBSCertList(derEncoded: &nodes)
            let signatureAlgorithm = try IETF.RFC.`5280`.AlgorithmIdentifier(derEncoded: &nodes)
            let signatureValue = try ISO.`8824`.`1`.BitString(derEncoded: &nodes)
            return Self(
                tbsCertList: tbsCertList,
                signatureAlgorithm: signatureAlgorithm,
                signatureValue: signatureValue
            )
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try coder.serialize(self.tbsCertList)
            try coder.serialize(self.signatureAlgorithm)
            try coder.serialize(self.signatureValue)
        }
    }
}
