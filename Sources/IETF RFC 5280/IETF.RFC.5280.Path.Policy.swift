public import ISO_8824_1

extension IETF.RFC.`5280`.Path {
    @frozen public struct Policy: Hashable, Sendable {
        public var acceptable: Swift.Set<ISO.`8824`.`1`.ObjectIdentifier>

        public var requiresExplicitPolicy: Bool

        public var inhibitsPolicyMapping: Bool

        public var inhibitsAnyPolicy: Bool

        public init(
            acceptable: Swift.Set<ISO.`8824`.`1`.ObjectIdentifier> = [IETF.RFC.`5280`.PolicyInformation.ID.anyPolicy],
            requiresExplicitPolicy: Bool = false,
            inhibitsPolicyMapping: Bool = false,
            inhibitsAnyPolicy: Bool = false
        ) {
            self.acceptable = acceptable
            self.requiresExplicitPolicy = requiresExplicitPolicy
            self.inhibitsPolicyMapping = inhibitsPolicyMapping
            self.inhibitsAnyPolicy = inhibitsAnyPolicy
        }
    }
}
