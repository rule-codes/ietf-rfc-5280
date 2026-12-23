private import Byte
import IETF_RFC_1123
private import IETF_RFC_3986
import ISO_8824_1

extension IETF.RFC.`5280`.NameConstraints {
    @frozen public enum URI {}
}

extension IETF.RFC.`5280`.NameConstraints.URI {
    public static func satisfies(host: some StringProtocol, constraint: some StringProtocol) -> Bool {
        guard let host = Self.domain(host) else { return false }
        return Self.relation(ofHost: host, to: constraint) == .inside
    }

    static func relation(
        of name: ISO.`8824`.`1`.IA5String,
        to constraint: ISO.`8824`.`1`.IA5String
    ) -> IETF.RFC.`5280`.GeneralSubtree.Relation {
        guard let host = Self.host(of: name) else { return .unclear }
        return Self.relation(ofHost: host, to: String(constraint))
    }

    static func relation(
        ofHost host: IETF.RFC.`1123`.Domain,
        to constraint: some StringProtocol
    ) -> IETF.RFC.`5280`.GeneralSubtree.Relation {
        if constraint.first == "." {
            guard let parent = Self.domain(constraint.dropFirst()) else { return .unclear }
            return host.isSubdomain(of: parent) ? .inside : .outside
        }
        guard let constraint = Self.domain(constraint) else { return .unclear }
        return host == constraint ? .inside : .outside
    }

    private static func host(of name: ISO.`8824`.`1`.IA5String) -> IETF.RFC.`1123`.Domain? {
        do throws(IETF.RFC.`3986`.Error) {
            let uri = try IETF.RFC.`3986`.URI(ascii: name.bytes.lazy.map { Byte($0) })
            guard case .registeredName(let host) = uri.host else { return nil }
            return Self.domain(host)
        } catch {
            return nil
        }
    }

    private static func domain(_ string: some StringProtocol) -> IETF.RFC.`1123`.Domain? {
        do throws(IETF.RFC.`1123`.Domain.Error) {
            return try IETF.RFC.`1123`.Domain(string)
        } catch {
            return nil
        }
    }
}
