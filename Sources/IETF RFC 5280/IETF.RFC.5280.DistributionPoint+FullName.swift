extension IETF.RFC.`5280`.DistributionPoint {
    public func fullName(
        certificateIssuer: IETF.RFC.`5280`.Name
    ) throws(Error) -> [IETF.RFC.`5280`.GeneralName]? {
        guard let distributionPoint = self.distributionPoint else { return nil }
        guard case .nameRelativeToCRLIssuer = distributionPoint, let cRLIssuer = self.cRLIssuer else {
            return distributionPoint.fullName(relativeTo: certificateIssuer)
        }
        guard cRLIssuer.count <= 1 else { throw .severalCRLIssuers }
        guard case .directoryName(let issuer) = cRLIssuer.first else { throw .crlIssuerNotDirectoryName }
        return distributionPoint.fullName(relativeTo: issuer)
    }
}
