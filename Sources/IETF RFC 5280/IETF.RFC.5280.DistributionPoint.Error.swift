extension IETF.RFC.`5280`.DistributionPoint {
    @frozen public enum Error: Swift.Error, Hashable {
        case severalCRLIssuers
        case crlIssuerNotDirectoryName
    }
}
