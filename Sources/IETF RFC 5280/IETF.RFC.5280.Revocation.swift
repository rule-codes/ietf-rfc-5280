extension IETF.RFC.`5280` {
    @frozen public struct Revocation: Hashable {
        public var lists: [IETF.RFC.`5280`.CertificateList]

        public var certificates: [IETF.RFC.`5280`.Certificate]

        public var deltas: IETF.RFC.`5280`.Revocation.Deltas

        public init(
            lists: [IETF.RFC.`5280`.CertificateList],
            certificates: [IETF.RFC.`5280`.Certificate] = [],
            deltas: IETF.RFC.`5280`.Revocation.Deltas = .applied
        ) {
            self.lists = lists
            self.certificates = certificates
            self.deltas = deltas
        }
    }
}
