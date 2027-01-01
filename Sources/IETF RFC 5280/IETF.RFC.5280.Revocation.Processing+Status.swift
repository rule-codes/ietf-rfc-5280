internal import ISO_8824_1

extension IETF.RFC.`5280`.Revocation.Processing {
    func status(
        of certificate: IETF.RFC.`5280`.Certificate,
        pending: Swift.Set<IETF.RFC.`5280`.TBSCertificate>
    ) -> IETF.RFC.`5280`.Revocation.Status {
        do throws(ISO.`8824`.`1`.Error) {
            guard try certificate.tbsCertificate.permitsNoRevAvail() else { return .undetermined }
            if try certificate.tbsCertificate.skipsRevocation() { return .unrevoked }
        } catch {
            return .undetermined
        }
        guard !pending.contains(certificate.tbsCertificate), let points = Self.distributionPoints(of: certificate) else {
            return .undetermined
        }
        let pending = pending.union([certificate.tbsCertificate])
        var covered = IETF.RFC.`5280`.ReasonFlags()
        for point in points {
            for list in self.complete {
                guard !IETF.RFC.`5280`.ReasonFlags.all.isSubset(of: covered) else { return .unrevoked }
                guard let reasons = list.reasons(for: certificate, in: point), !reasons.isSubset(of: covered),
                    let key = self.key(signing: list, pending: pending)
                else { continue }
                do throws(ISO.`8824`.`1`.Error) {
                    if let reason = try self.reason(for: certificate, on: list, signedWith: key), reason != .removeFromCRL {
                        return .revoked(reason)
                    }
                    covered = covered.union(reasons)
                } catch {
                    continue
                }
            }
        }
        return IETF.RFC.`5280`.ReasonFlags.all.isSubset(of: covered) ? .unrevoked : .undetermined
    }

    private static func distributionPoints(
        of certificate: IETF.RFC.`5280`.Certificate
    ) -> [IETF.RFC.`5280`.DistributionPoint]? {
        do throws(ISO.`8824`.`1`.Error) {
            let named = certificate.tbsCertificate.extensions.first(identified: IETF.RFC.`5280`.Extension.ID.cRLDistributionPoints)
            let points = try named.map { found throws(ISO.`8824`.`1`.Error) in
                try IETF.RFC.`5280`.CRLDistributionPoints(found).distributionPoints
            }
            return (points ?? []) + [try IETF.RFC.`5280`.DistributionPoint(certificateIssuerOf: certificate)]
        } catch {
            return nil
        }
    }

    private func reason(
        for certificate: IETF.RFC.`5280`.Certificate,
        on list: IETF.RFC.`5280`.CertificateList,
        signedWith key: IETF.RFC.`5280`.SubjectPublicKeyInfo
    ) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.CRLReason? {
        let delta = self.deltas.first { list.isCombinable(withDelta: $0) && self.listSignature($0, key) }
        if let listed = try delta?.reason(for: certificate) { return listed }
        return try list.reason(for: certificate)
    }
}
