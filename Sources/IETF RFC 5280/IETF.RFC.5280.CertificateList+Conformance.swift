internal import ISO_8824_1
internal import ISO_8825_1

extension IETF.RFC.`5280`.CertificateList {
    public var isRFC5280Conformant: Bool {
        guard self.hasConsistentSignatureAlgorithm, self.tbsCertList.isRFC5280Conformant else { return false }
        do throws(ISO.`8824`.`1`.Error) {
            var serializer = ISO.`8825`.`1`.DER.Serializer()
            try serializer.serialize(self.tbsCertList)
            return serializer.serializedBytes == self.tbsCertListBytes
        } catch {
            return false
        }
    }
}
