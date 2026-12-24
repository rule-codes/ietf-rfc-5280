extension IETF.RFC.`5280`.Revocation {
    struct Processing {
        let complete: [IETF.RFC.`5280`.CertificateList]
        let deltas: [IETF.RFC.`5280`.CertificateList]
        let certificates: [IETF.RFC.`5280`.Certificate]
        let anchor: IETF.RFC.`5280`.TrustAnchor
        let time: IETF.RFC.`5280`.Time
        let signature: (IETF.RFC.`5280`.Certificate, IETF.RFC.`5280`.SubjectPublicKeyInfo) -> Bool
        let listSignature: (IETF.RFC.`5280`.CertificateList, IETF.RFC.`5280`.SubjectPublicKeyInfo) -> Bool

        init(
            _ revocation: IETF.RFC.`5280`.Revocation,
            from anchor: IETF.RFC.`5280`.TrustAnchor,
            at time: IETF.RFC.`5280`.Time,
            verifying signature: @escaping (IETF.RFC.`5280`.Certificate, IETF.RFC.`5280`.SubjectPublicKeyInfo) -> Bool,
            verifyingList listSignature: @escaping (IETF.RFC.`5280`.CertificateList, IETF.RFC.`5280`.SubjectPublicKeyInfo) -> Bool
        ) {
            let current = revocation.lists
                .filter { $0.isCurrent(at: time) && $0.isProcessable }
                .sorted { $1.tbsCertList.thisUpdate < $0.tbsCertList.thisUpdate }
            self.complete = current.filter { !$0.isDelta }
            self.deltas =
                switch revocation.deltas {
                case .applied: current.filter { $0.isDelta && $0.tbsCertList.thisUpdate <= time }
                case .ignored: []
                }
            self.certificates = revocation.certificates
            self.anchor = anchor
            self.time = time
            self.signature = signature
            self.listSignature = listSignature
        }
    }
}
