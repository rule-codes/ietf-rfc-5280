import IETF_RFC_1123

extension IETF.RFC.`5280`.NameConstraints {
    @frozen public enum URI {}
}

extension IETF.RFC.`5280`.NameConstraints.URI {
    public static func satisfies(host: some StringProtocol, constraint: some StringProtocol) -> Bool {
        guard let host = Self.domain(host) else { return false }
        if constraint.first == "." {
            guard let constraint = Self.domain(constraint.dropFirst()) else { return false }
            return host.isSubdomain(of: constraint)
        }
        guard let constraint = Self.domain(constraint) else { return false }
        return host == constraint
    }

    private static func domain(_ string: some StringProtocol) -> IETF.RFC.`1123`.Domain? {
        do throws(IETF.RFC.`1123`.Domain.Error) {
            return try IETF.RFC.`1123`.Domain(string)
        } catch {
            return nil
        }
    }
}
