public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct Certificate: Hashable {
        public let tbsCertificate: IETF.RFC.`5280`.TBSCertificate

        public let signatureAlgorithm: IETF.RFC.`5280`.AlgorithmIdentifier

        public let signatureValue: ISO.`8824`.`1`.BitString

        public let tbsCertificateBytes: [UInt8]

        public init(
            tbsCertificate: IETF.RFC.`5280`.TBSCertificate,
            signatureAlgorithm: IETF.RFC.`5280`.AlgorithmIdentifier,
            signatureValue: ISO.`8824`.`1`.BitString
        ) throws(ISO.`8824`.`1`.Error) {
            var serializer = ISO.`8825`.`1`.DER.Serializer()
            try serializer.serialize(tbsCertificate)
            self.tbsCertificate = tbsCertificate
            self.signatureAlgorithm = signatureAlgorithm
            self.signatureValue = signatureValue
            self.tbsCertificateBytes = serializer.serializedBytes
        }

        init(
            tbsCertificate: IETF.RFC.`5280`.TBSCertificate,
            signatureAlgorithm: IETF.RFC.`5280`.AlgorithmIdentifier,
            signatureValue: ISO.`8824`.`1`.BitString,
            tbsCertificateBytes: [UInt8]
        ) {
            self.tbsCertificate = tbsCertificate
            self.signatureAlgorithm = signatureAlgorithm
            self.signatureValue = signatureValue
            self.tbsCertificateBytes = tbsCertificateBytes
        }
    }
}

extension IETF.RFC.`5280`.Certificate {
    public var hasConsistentSignatureAlgorithm: Bool {
        self.signatureAlgorithm == self.tbsCertificate.signature
    }

    public var isSelfIssued: Bool {
        !self.isUnsigned && self.tbsCertificate.issuer.matches(self.tbsCertificate.subject)
    }

    var isUnsigned: Bool {
        self.signatureAlgorithm.algorithm == IETF.RFC.`5280`.AlgorithmIdentifier.unsigned
    }
}

extension IETF.RFC.`5280`.Certificate: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self = try ISO.`8825`.`1`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            guard let tbsNode = nodes.next() else {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "Certificate is missing tbsCertificate")
            }
            let tbsCertificate = try IETF.RFC.`5280`.TBSCertificate(derEncoded: tbsNode)
            let signatureAlgorithm = try IETF.RFC.`5280`.AlgorithmIdentifier(derEncoded: &nodes)
            let signatureValue = try ISO.`8824`.`1`.BitString(derEncoded: &nodes)
            return Self(
                tbsCertificate: tbsCertificate,
                signatureAlgorithm: signatureAlgorithm,
                signatureValue: signatureValue,
                tbsCertificateBytes: Array(tbsNode.encodedBytes)
            )
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            coder.serializeRawBytes(self.tbsCertificateBytes)
            try coder.serialize(self.signatureAlgorithm)
            try coder.serialize(self.signatureValue)
        }
    }
}
