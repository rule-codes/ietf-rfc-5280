extension IETF.RFC.`5280`.Extension {
    @frozen public enum Criticality: Hashable, Sendable {
        case critical
        case noncritical
    }
}
