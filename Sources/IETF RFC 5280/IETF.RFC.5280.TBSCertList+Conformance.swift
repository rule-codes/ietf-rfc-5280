internal import ISO_8824_1

extension IETF.RFC.`5280`.TBSCertList {
    public var isRFC5280Conformant: Bool {
        guard self.version == .v2 else { return false }
        guard !self.issuer.isEmpty, self.issuer.isRFC5280Conformant else { return false }
        guard self.thisUpdate.isRFC5280Conformant, let nextUpdate = self.nextUpdate, nextUpdate.isRFC5280Conformant else {
            return false
        }
        do throws(ISO.`8824`.`1`.Error) {
            guard try self.crlExtensionsAreRFC5280Conformant() else { return false }
            let isDelta = self.crlExtensions.first(identified: IETF.RFC.`5280`.Extension.ID.deltaCRLIndicator) != nil
            for entry in self.revokedCertificates {
                guard try Self.isRFC5280Conformant(entry, isDelta: isDelta) else { return false }
            }
            return true
        } catch {
            return false
        }
    }

    private func crlExtensionsAreRFC5280Conformant() throws(ISO.`8824`.`1`.Error) -> Bool {
        typealias ID = IETF.RFC.`5280`.Extension.ID
        guard self.crlExtensions.hasDistinctIdentifiers,
            self.crlExtensions.first(identified: ID.cRLNumber) != nil,
            self.crlExtensions.first(identified: ID.authorityKeyIdentifier) != nil
        else { return false }
        let isDelta = self.crlExtensions.first(identified: ID.deltaCRLIndicator) != nil

        for found in self.crlExtensions {
            switch found.extnID {
            case ID.authorityKeyIdentifier:
                let identifier = try IETF.RFC.`5280`.AuthorityKeyIdentifier(found)
                if found.critical || !identifier.isRFC5280Conformant { return false }

            case ID.cRLNumber:
                let number = try IETF.RFC.`5280`.CRLNumber(found)
                if found.critical || !number.isRFC5280Conformant { return false }

            case ID.deltaCRLIndicator:
                let indicator = try IETF.RFC.`5280`.DeltaCRLIndicator(found)
                if !found.critical || !indicator.baseCRLNumber.isRFC5280Conformant { return false }

            case ID.issuingDistributionPoint:
                let point = try IETF.RFC.`5280`.IssuingDistributionPoint(found)
                if !found.critical || !point.isRFC5280Conformant { return false }

            case ID.issuerAlternativeName:
                if !(try IETF.RFC.`5280`.IssuerAlternativeName(found)).isRFC5280Conformant { return false }

            case ID.freshestCRL:
                let freshest = try IETF.RFC.`5280`.FreshestCRL(found)
                let points = freshest.distributionPoints
                if found.critical || isDelta || !freshest.isRFC5280Conformant || points.contains(where: { $0.reasons != nil || $0.cRLIssuer != nil }) {
                    return false
                }

            case ID.authorityInformationAccess:
                let access = try IETF.RFC.`5280`.AuthorityInformationAccess(found)
                let caIssuers = IETF.RFC.`5280`.AccessDescription.ID.caIssuers
                if found.critical || !access.descriptions.allSatisfy({ $0.accessMethod == caIssuers && $0.isRFC5280Conformant }) { return false }

            default:
                continue
            }
        }
        return true
    }

    private static func isRFC5280Conformant(
        _ entry: RevokedCertificate,
        isDelta: Bool
    ) throws(ISO.`8824`.`1`.Error) -> Bool {
        typealias ID = IETF.RFC.`5280`.Extension.ID
        guard entry.userCertificate.isRFC5280Conformant,
            entry.revocationDate.isRFC5280Conformant,
            entry.crlEntryExtensions.hasDistinctIdentifiers
        else { return false }

        for found in entry.crlEntryExtensions {
            switch found.extnID {
            case ID.reasonCode:
                let reason = try IETF.RFC.`5280`.CRLReason(found)
                if found.critical || !reason.isRFC5280Conformant || (reason == .removeFromCRL && !isDelta) { return false }

            case ID.invalidityDate:
                let invalidity = try IETF.RFC.`5280`.InvalidityDate(found)
                if found.critical || !invalidity.date.rawFractionalSeconds.isEmpty { return false }

            case ID.certificateIssuer:
                let issuer = try IETF.RFC.`5280`.CertificateIssuer(found)
                if !found.critical || !issuer.isRFC5280Conformant { return false }

            default:
                continue
            }
        }
        return true
    }
}
