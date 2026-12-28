public import ISO_8824_1

extension IETF.RFC.`5280`.Certificate {
    public func permits(_ purpose: ISO.`8824`.`1`.ObjectIdentifier) throws(ISO.`8824`.`1`.Error) -> Bool {
        guard try self.keyPurposesAllow(purpose) else { return false }
        return try self.keyUsageIsConsistent(with: purpose)
    }

    public func designates(_ purpose: ISO.`8824`.`1`.ObjectIdentifier) throws(ISO.`8824`.`1`.Error) -> Bool {
        guard let named = try self.keyPurposes(), named.contains(purpose) else { return false }
        return try self.keyUsageIsConsistent(with: purpose)
    }

    func keyPurposesAllow(_ purpose: ISO.`8824`.`1`.ObjectIdentifier) throws(ISO.`8824`.`1`.Error) -> Bool {
        guard let named = try self.keyPurposes() else { return true }
        return named.contains(purpose) || named.contains(IETF.RFC.`5280`.ExtendedKeyUsage.ID.anyExtendedKeyUsage)
    }

    private func keyPurposes() throws(ISO.`8824`.`1`.Error) -> [ISO.`8824`.`1`.ObjectIdentifier]? {
        let identifier = IETF.RFC.`5280`.ExtendedKeyUsage.extensionID
        guard let found = self.tbsCertificate.extensions.first(where: { $0.extnID == identifier }) else { return nil }
        return try IETF.RFC.`5280`.ExtendedKeyUsage(found).keyPurposeIDs
    }

    private func keyUsageIsConsistent(with purpose: ISO.`8824`.`1`.ObjectIdentifier) throws(ISO.`8824`.`1`.Error) -> Bool {
        let identifier = IETF.RFC.`5280`.KeyUsage.extensionID
        guard let found = self.tbsCertificate.extensions.first(where: { $0.extnID == identifier }) else { return true }
        let usage = try IETF.RFC.`5280`.KeyUsage(found)
        switch purpose {
        case IETF.RFC.`5280`.ExtendedKeyUsage.ID.serverAuth:
            return usage.digitalSignature || usage.keyEncipherment || usage.keyAgreement

        case IETF.RFC.`5280`.ExtendedKeyUsage.ID.clientAuth:
            return usage.digitalSignature || usage.keyAgreement

        case IETF.RFC.`5280`.ExtendedKeyUsage.ID.codeSigning:
            return usage.digitalSignature

        case IETF.RFC.`5280`.ExtendedKeyUsage.ID.emailProtection:
            return usage.digitalSignature || usage.nonRepudiation || usage.keyEncipherment || usage.keyAgreement

        case IETF.RFC.`5280`.ExtendedKeyUsage.ID.timeStamping, IETF.RFC.`5280`.ExtendedKeyUsage.ID.ocspSigning:
            return usage.digitalSignature || usage.nonRepudiation

        default:
            return true
        }
    }
}
