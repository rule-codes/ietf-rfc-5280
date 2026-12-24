public import ISO_8824_1

extension IETF.RFC.`5280`.Path {
    @frozen public struct Output: Hashable, Sendable {
        public let subjectPublicKeyInfo: IETF.RFC.`5280`.SubjectPublicKeyInfo

        public let authorityConstrainedPolicies: Swift.Set<ISO.`8824`.`1`.ObjectIdentifier>

        public let userConstrainedPolicies: Swift.Set<ISO.`8824`.`1`.ObjectIdentifier>

        public init(
            subjectPublicKeyInfo: IETF.RFC.`5280`.SubjectPublicKeyInfo,
            authorityConstrainedPolicies: Swift.Set<ISO.`8824`.`1`.ObjectIdentifier>,
            userConstrainedPolicies: Swift.Set<ISO.`8824`.`1`.ObjectIdentifier>
        ) {
            self.subjectPublicKeyInfo = subjectPublicKeyInfo
            self.authorityConstrainedPolicies = authorityConstrainedPolicies
            self.userConstrainedPolicies = userConstrainedPolicies
        }
    }
}
