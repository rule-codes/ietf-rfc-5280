public import ISO_8824_1

extension IETF.RFC.`5280`.ExtendedKeyUsage {
    @frozen public enum ID {}
}

extension IETF.RFC.`5280`.ExtendedKeyUsage.ID {
    public static let anyExtendedKeyUsage: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 37, 0]

    public static let serverAuth: ISO.`8824`.`1`.ObjectIdentifier = [1, 3, 6, 1, 5, 5, 7, 3, 1]

    public static let clientAuth: ISO.`8824`.`1`.ObjectIdentifier = [1, 3, 6, 1, 5, 5, 7, 3, 2]

    public static let codeSigning: ISO.`8824`.`1`.ObjectIdentifier = [1, 3, 6, 1, 5, 5, 7, 3, 3]

    public static let emailProtection: ISO.`8824`.`1`.ObjectIdentifier = [1, 3, 6, 1, 5, 5, 7, 3, 4]

    public static let timeStamping: ISO.`8824`.`1`.ObjectIdentifier = [1, 3, 6, 1, 5, 5, 7, 3, 8]

    public static let ocspSigning: ISO.`8824`.`1`.ObjectIdentifier = [1, 3, 6, 1, 5, 5, 7, 3, 9]
}
