public import IETF_RFC_1123

extension IETF.RFC.`5280`.NameConstraints {
    @frozen public enum DNSName {}
}

extension IETF.RFC.`5280`.NameConstraints.DNSName {
    public static func satisfies(
        _ name: IETF.RFC.`1123`.Domain,
        constraint: IETF.RFC.`1123`.Domain
    ) -> Bool {
        name == constraint || name.isSubdomain(of: constraint)
    }

    public static func satisfies(_ name: some StringProtocol, constraint: some StringProtocol) -> Bool {
        guard !constraint.isEmpty else { return true }
        guard
            let name = Self.domain(name),
            let constraint = Self.domain(constraint)
        else { return false }
        return Self.satisfies(name, constraint: constraint)
    }

    private static func domain(_ string: some StringProtocol) -> IETF.RFC.`1123`.Domain? {
        do throws(IETF.RFC.`1123`.Domain.Error) {
            return try IETF.RFC.`1123`.Domain(string)
        } catch {
            return nil
        }
    }
}
