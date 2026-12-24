public import ISO_8824_1

extension IETF.RFC.`5280`.DistributionPoint {
    public init(certificateIssuerOf certificate: IETF.RFC.`5280`.Certificate) throws(ISO.`8824`.`1`.Error) {
        let tbs = certificate.tbsCertificate
        let found = tbs.extensions.first(identified: IETF.RFC.`5280`.Extension.ID.issuerAlternativeName)
        let alternative = try found.map { found throws(ISO.`8824`.`1`.Error) in
            try IETF.RFC.`5280`.IssuerAlternativeName(found).names
        }
        self.init(distributionPoint: .fullName([.directoryName(tbs.issuer)] + (alternative ?? [])))
    }
}
