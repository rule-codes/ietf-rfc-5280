extension IETF.RFC.`5280`.Revocation {
    public func status(
        of certificate: IETF.RFC.`5280`.Certificate,
        from anchor: IETF.RFC.`5280`.TrustAnchor,
        at time: IETF.RFC.`5280`.Time,
        verifying signature: (IETF.RFC.`5280`.Certificate, IETF.RFC.`5280`.SubjectPublicKeyInfo) -> Bool,
        verifyingList listSignature: (IETF.RFC.`5280`.CertificateList, IETF.RFC.`5280`.SubjectPublicKeyInfo) -> Bool
    ) -> IETF.RFC.`5280`.Revocation.Status {
        withoutActuallyEscaping(signature) { signature in
            withoutActuallyEscaping(listSignature) { listSignature in
                IETF.RFC.`5280`.Revocation.Processing(
                    self,
                    from: anchor,
                    at: time,
                    verifying: signature,
                    verifyingList: listSignature
                )
                .status(of: certificate, pending: [])
            }
        }
    }
}
