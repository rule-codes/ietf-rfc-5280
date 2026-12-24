public import ISO_8824_1

extension IETF.RFC.`5280`.CertificateList {
    public var isProcessable: Bool {
        do throws(ISO.`8824`.`1`.Error) {
            let isIndirect = try self.issuingDistributionPoint()?.indirectCRL ?? false
            guard try Self.processes(self.tbsCertList.crlExtensions) else { return false }
            for entry in self.tbsCertList.revokedCertificates {
                guard try Self.processes(entry.crlEntryExtensions, isIndirect: isIndirect) else { return false }
            }
            return true
        } catch {
            return false
        }
    }

    public func reason(
        for certificate: IETF.RFC.`5280`.Certificate
    ) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.CRLReason? {
        let serialNumber = certificate.tbsCertificate.serialNumber
        let issuer = IETF.RFC.`5280`.GeneralName.directoryName(certificate.tbsCertificate.issuer)
        var issuers = [IETF.RFC.`5280`.GeneralName.directoryName(self.tbsCertList.issuer)]
        for entry in self.tbsCertList.revokedCertificates {
            if let found = entry.crlEntryExtensions.first(identified: IETF.RFC.`5280`.Extension.ID.certificateIssuer) {
                issuers = try IETF.RFC.`5280`.CertificateIssuer(found).names
            }
            guard entry.userCertificate == serialNumber, issuers.contains(where: { $0.matches(issuer) }) else { continue }
            guard let found = entry.crlEntryExtensions.first(identified: IETF.RFC.`5280`.Extension.ID.reasonCode) else {
                return .unspecified
            }
            return try IETF.RFC.`5280`.CRLReason(found)
        }
        return nil
    }

    private static func processes(_ extensions: [IETF.RFC.`5280`.Extension]) throws(ISO.`8824`.`1`.Error) -> Bool {
        typealias ID = IETF.RFC.`5280`.Extension.ID
        guard extensions.hasDistinctIdentifiers else { return false }
        for found in extensions {
            switch found.extnID {
            case ID.authorityKeyIdentifier: _ = try IETF.RFC.`5280`.AuthorityKeyIdentifier(found)
            case ID.cRLNumber: _ = try IETF.RFC.`5280`.CRLNumber(found)
            case ID.deltaCRLIndicator: _ = try IETF.RFC.`5280`.DeltaCRLIndicator(found)
            case ID.issuingDistributionPoint: _ = try IETF.RFC.`5280`.IssuingDistributionPoint(found)
            case ID.issuerAlternativeName: _ = try IETF.RFC.`5280`.IssuerAlternativeName(found)
            case ID.freshestCRL: _ = try IETF.RFC.`5280`.FreshestCRL(found)
            case ID.authorityInformationAccess: _ = try IETF.RFC.`5280`.AuthorityInformationAccess(found)

            default:
                if found.critical { return false }
            }
        }
        return true
    }

    private static func processes(
        _ extensions: [IETF.RFC.`5280`.Extension],
        isIndirect: Bool
    ) throws(ISO.`8824`.`1`.Error) -> Bool {
        typealias ID = IETF.RFC.`5280`.Extension.ID
        guard extensions.hasDistinctIdentifiers else { return false }
        for found in extensions {
            switch found.extnID {
            case ID.reasonCode: _ = try IETF.RFC.`5280`.CRLReason(found)
            case ID.invalidityDate: _ = try IETF.RFC.`5280`.InvalidityDate(found)

            case ID.certificateIssuer:
                _ = try IETF.RFC.`5280`.CertificateIssuer(found)
                if !isIndirect { return false }

            default:
                if found.critical { return false }
            }
        }
        return true
    }
}
