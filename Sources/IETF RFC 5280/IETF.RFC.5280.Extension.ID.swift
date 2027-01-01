public import ISO_8824_1

extension IETF.RFC.`5280`.Extension {
    public enum ID {}
}

extension IETF.RFC.`5280`.Extension.ID {
    public static let authorityKeyIdentifier: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 35]

    public static let subjectKeyIdentifier: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 14]

    public static let keyUsage: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 15]

    public static let certificatePolicies: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 32]

    public static let policyMappings: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 33]

    public static let subjectAlternativeName: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 17]

    public static let issuerAlternativeName: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 18]

    public static let subjectDirectoryAttributes: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 9]

    public static let basicConstraints: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 19]

    public static let nameConstraints: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 30]

    public static let policyConstraints: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 36]

    public static let extendedKeyUsage: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 37]

    public static let cRLDistributionPoints: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 31]

    public static let inhibitAnyPolicy: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 54]

    public static let freshestCRL: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 46]

    public static let authorityInformationAccess: ISO.`8824`.`1`.ObjectIdentifier = [1, 3, 6, 1, 5, 5, 7, 1, 1]

    public static let subjectInformationAccess: ISO.`8824`.`1`.ObjectIdentifier = [1, 3, 6, 1, 5, 5, 7, 1, 11]

    public static let privateKeyUsagePeriod: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 16]

    public static let noRevAvail: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 56]

    public static let ocspNoCheck: ISO.`8824`.`1`.ObjectIdentifier = [1, 3, 6, 1, 5, 5, 7, 48, 1, 5]
}

extension IETF.RFC.`5280`.Extension.ID {
    public static let cRLNumber: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 20]

    public static let deltaCRLIndicator: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 27]

    public static let issuingDistributionPoint: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 28]

    public static let reasonCode: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 21]

    public static let invalidityDate: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 24]

    public static let certificateIssuer: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 29]

    public static let holdInstructionCode: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 29, 23]
}
