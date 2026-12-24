internal import ISO_8824_1

extension IETF.RFC.`5280`.CertificateList {
    public func isCurrent(at time: IETF.RFC.`5280`.Time) -> Bool {
        self.tbsCertList.nextUpdate.map { time <= $0 } ?? false
    }

    public func reasons(
        for certificate: IETF.RFC.`5280`.Certificate,
        in point: IETF.RFC.`5280`.DistributionPoint
    ) -> IETF.RFC.`5280`.ReasonFlags? {
        do throws(ISO.`8824`.`1`.Error) {
            let issuing = try self.issuingDistributionPoint()
            guard self.isIssued(for: certificate, in: point, issuing: issuing) else { return nil }
            guard let issuing else { return point.reasons ?? .all }
            guard try self.covers(certificate, in: point, issuing: issuing) else { return nil }
            guard let some = issuing.onlySomeReasons else { return point.reasons ?? .all }
            return point.reasons.map { $0.intersection(some) } ?? some
        } catch {
            return nil
        }
    }

    func issuingDistributionPoint() throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.IssuingDistributionPoint? {
        let found = self.tbsCertList.crlExtensions.first(identified: IETF.RFC.`5280`.Extension.ID.issuingDistributionPoint)
        return try found.map { found throws(ISO.`8824`.`1`.Error) in
            try IETF.RFC.`5280`.IssuingDistributionPoint(found)
        }
    }

    private func isIssued(
        for certificate: IETF.RFC.`5280`.Certificate,
        in point: IETF.RFC.`5280`.DistributionPoint,
        issuing: IETF.RFC.`5280`.IssuingDistributionPoint?
    ) -> Bool {
        guard let cRLIssuer = point.cRLIssuer else {
            return self.tbsCertList.issuer.matches(certificate.tbsCertificate.issuer)
        }
        return issuing?.indirectCRL == true && cRLIssuer.contains { $0.matches(.directoryName(self.tbsCertList.issuer)) }
    }

    private func covers(
        _ certificate: IETF.RFC.`5280`.Certificate,
        in point: IETF.RFC.`5280`.DistributionPoint,
        issuing: IETF.RFC.`5280`.IssuingDistributionPoint
    ) throws(ISO.`8824`.`1`.Error) -> Bool {
        if let name = issuing.distributionPoint {
            let names = name.fullName(relativeTo: self.tbsCertList.issuer)
            let pointNames = Self.names(of: point, certificateIssuer: certificate.tbsCertificate.issuer)
            guard names.contains(where: { name in pointNames.contains { name.matches($0) } }) else { return false }
        }
        let found = certificate.tbsCertificate.extensions.first(identified: IETF.RFC.`5280`.Extension.ID.basicConstraints)
        let constraints = try found.map { found throws(ISO.`8824`.`1`.Error) in
            try IETF.RFC.`5280`.BasicConstraints(found)
        }
        let isAuthority = constraints?.isCA ?? false
        if issuing.onlyContainsUserCerts, isAuthority { return false }
        if issuing.onlyContainsCACerts, !isAuthority { return false }
        return !issuing.onlyContainsAttributeCerts
    }

    private static func names(
        of point: IETF.RFC.`5280`.DistributionPoint,
        certificateIssuer: IETF.RFC.`5280`.Name
    ) -> [IETF.RFC.`5280`.GeneralName] {
        do throws(IETF.RFC.`5280`.DistributionPoint.Error) {
            return try point.fullName(certificateIssuer: certificateIssuer) ?? point.cRLIssuer ?? []
        } catch {
            return []
        }
    }
}
