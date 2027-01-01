internal import ISO_8824_1
internal import ISO_8825_1

extension IETF.RFC.`5280`.Certificate {
    public var isRFC5280Conformant: Bool {
        guard self.hasConsistentSignatureAlgorithm, self.tbsCertificate.isRFC5280Conformant else { return false }
        if self.isUnsigned, self.signatureAlgorithm.parameters != nil || !self.signatureValue.bytes.isEmpty { return false }
        do throws(ISO.`8824`.`1`.Error) {
            var serializer = ISO.`8825`.`1`.DER.Serializer()
            try serializer.serialize(self.tbsCertificate)
            return serializer.serializedBytes == self.tbsCertificateBytes
        } catch {
            return false
        }
    }
}
