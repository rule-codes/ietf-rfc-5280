extension IETF.RFC.`5280`.ORAddress {
    @frozen public enum PostalAttribute: Int, Hashable, CaseIterable {
        case physicalDeliveryOfficeName = 10

        case physicalDeliveryOfficeNumber = 11

        case extensionORAddressComponents = 12

        case physicalDeliveryPersonalName = 13

        case physicalDeliveryOrganizationName = 14

        case extensionPhysicalDeliveryAddressComponents = 15

        case streetAddress = 17

        case postOfficeBoxAddress = 18

        case posteRestanteAddress = 19

        case uniquePostalName = 20

        case localPostalAttributes = 21
    }
}

extension IETF.RFC.`5280`.ORAddress.PostalAttribute {
    var typeNumber: Int { self.rawValue }
}
