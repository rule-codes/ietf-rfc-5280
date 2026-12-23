public import IETF_RFC_1123
import ISO_8824_1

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

    static func relation(
        of name: IETF.RFC.`5280`.GeneralName,
        to constraint: ISO.`8824`.`1`.IA5String
    ) -> IETF.RFC.`5280`.GeneralSubtree.Relation {
        guard !constraint.bytes.isEmpty else { return .inside }
        guard let constraint = Self.domain(String(constraint)) else { return .unclear }
        if let domain = name.domain {
            return Self.satisfies(domain, constraint: constraint) ? .inside : .outside
        }
        guard let parent = name.wildcardParent else { return .unclear }
        if Self.satisfies(parent, constraint: constraint) { return .inside }
        return constraint.parent() == parent ? .unclear : .outside
    }

    private static func domain(_ string: some StringProtocol) -> IETF.RFC.`1123`.Domain? {
        do throws(IETF.RFC.`1123`.Domain.Error) {
            return try IETF.RFC.`1123`.Domain(string)
        } catch {
            return nil
        }
    }
}
