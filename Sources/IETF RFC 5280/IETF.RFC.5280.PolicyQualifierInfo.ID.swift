public import ISO_8824

extension IETF.RFC.`5280`.PolicyQualifierInfo {
    @frozen public enum ID {}
}

extension IETF.RFC.`5280`.PolicyQualifierInfo.ID {
    public static let cps: ISO.`8824`.ObjectIdentifier = [1, 3, 6, 1, 5, 5, 7, 2, 1]

    public static let unotice: ISO.`8824`.ObjectIdentifier = [1, 3, 6, 1, 5, 5, 7, 2, 2]
}
