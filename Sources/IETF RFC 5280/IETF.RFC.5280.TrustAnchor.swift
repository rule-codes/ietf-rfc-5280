extension IETF.RFC.`5280` {
    @frozen public struct TrustAnchor: Hashable, Sendable {
        public var name: IETF.RFC.`5280`.Name

        public var subjectPublicKeyInfo: IETF.RFC.`5280`.SubjectPublicKeyInfo

        public init(name: IETF.RFC.`5280`.Name, subjectPublicKeyInfo: IETF.RFC.`5280`.SubjectPublicKeyInfo) {
            self.name = name
            self.subjectPublicKeyInfo = subjectPublicKeyInfo
        }
    }
}

extension IETF.RFC.`5280`.TrustAnchor {
    public init(_ certificate: IETF.RFC.`5280`.Certificate) {
        self.init(
            name: certificate.tbsCertificate.subject,
            subjectPublicKeyInfo: certificate.tbsCertificate.subjectPublicKeyInfo
        )
    }
}
