internal import ISO_8824_1

extension IETF.RFC.`5280`.Certificate {
    var namesItselfAsIssuerOfItsList: Bool {
        let extensions = self.tbsCertificate.extensions
        guard let found = extensions.first(identified: IETF.RFC.`5280`.Extension.ID.cRLDistributionPoints) else { return false }
        let subject = IETF.RFC.`5280`.GeneralName.directoryName(self.tbsCertificate.subject)
        do throws(ISO.`8824`.`1`.Error) {
            let points = try IETF.RFC.`5280`.CRLDistributionPoints(found).distributionPoints
            return points.contains { point in (point.cRLIssuer ?? []).contains { $0.matches(subject) } }
        } catch {
            return false
        }
    }

    public var permitsRevocationListSigning: Bool {
        guard self.tbsCertificate.version >= .v3 else { return true }
        guard let found = self.tbsCertificate.extensions.first(identified: IETF.RFC.`5280`.Extension.ID.keyUsage) else {
            return false
        }
        do throws(ISO.`8824`.`1`.Error) {
            return try IETF.RFC.`5280`.KeyUsage(found).cRLSign
        } catch {
            return false
        }
    }
}
