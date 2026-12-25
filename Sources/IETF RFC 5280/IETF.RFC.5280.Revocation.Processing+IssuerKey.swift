extension IETF.RFC.`5280`.Revocation.Processing {
    func key(
        signing list: IETF.RFC.`5280`.CertificateList,
        pending: Swift.Set<IETF.RFC.`5280`.TBSCertificate>
    ) -> IETF.RFC.`5280`.SubjectPublicKeyInfo? {
        let issuer = list.tbsCertList.issuer
        if self.anchor.permitsRevocationListSigning, self.anchor.name.matches(issuer), self.listSignature(list, self.anchor.subjectPublicKeyInfo) {
            return self.anchor.subjectPublicKeyInfo
        }
        var paths = self.certificates
            .filter { $0.tbsCertificate.subject.matches(issuer) && $0.permitsRevocationListSigning }
            .map { [$0] }
        var remaining = 64
        while remaining > 0, let path = paths.popLast(), let top = path.first {
            remaining -= 1
            if top.tbsCertificate.issuer.matches(self.anchor.name),
                let key = self.validatedKey(of: path, pending: pending),
                self.listSignature(list, key)
            {
                return key
            }
            for parent in self.certificates
            where parent.tbsCertificate.subject.matches(top.tbsCertificate.issuer) && !path.contains(parent) {
                paths.append([parent] + path)
            }
        }
        return nil
    }

    private func validatedKey(
        of path: [IETF.RFC.`5280`.Certificate],
        pending: Swift.Set<IETF.RFC.`5280`.TBSCertificate>
    ) -> IETF.RFC.`5280`.SubjectPublicKeyInfo? {
        do throws(IETF.RFC.`5280`.Path.Error) {
            return try IETF.RFC.`5280`.Path(path).validate(
                from: self.anchor,
                at: self.time,
                revocation: { certificate, _ in
                    certificate == path.last && pending.contains(certificate.tbsCertificate) && certificate.namesItselfAsIssuerOfItsList
                        ? .unrevoked : self.status(of: certificate, pending: pending)
                },
                verifying: self.signature
            )
            .subjectPublicKeyInfo
        } catch {
            return nil
        }
    }
}
