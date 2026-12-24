public import ISO_8824_1

extension IETF.RFC.`5280`.AccessDescription {
    @frozen public enum ID {}
}

extension IETF.RFC.`5280`.AccessDescription.ID {
    public static let ocsp: ISO.`8824`.`1`.ObjectIdentifier = [1, 3, 6, 1, 5, 5, 7, 48, 1]

    public static let caIssuers: ISO.`8824`.`1`.ObjectIdentifier = [1, 3, 6, 1, 5, 5, 7, 48, 2]

    public static let timeStamping: ISO.`8824`.`1`.ObjectIdentifier = [1, 3, 6, 1, 5, 5, 7, 48, 3]

    public static let caRepository: ISO.`8824`.`1`.ObjectIdentifier = [1, 3, 6, 1, 5, 5, 7, 48, 5]
}
