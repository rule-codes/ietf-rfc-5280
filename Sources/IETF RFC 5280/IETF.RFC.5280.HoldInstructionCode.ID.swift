public import ISO_8824_1

extension IETF.RFC.`5280`.HoldInstructionCode {
    @frozen public enum ID {}
}

extension IETF.RFC.`5280`.HoldInstructionCode.ID {
    public static let none: ISO.`8824`.`1`.ObjectIdentifier = [2, 2, 840, 10040, 2, 1]

    public static let callIssuer: ISO.`8824`.`1`.ObjectIdentifier = [2, 2, 840, 10040, 2, 2]

    public static let reject: ISO.`8824`.`1`.ObjectIdentifier = [2, 2, 840, 10040, 2, 3]
}
