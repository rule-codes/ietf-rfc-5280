extension IETF.RFC.`5280`.Extension {
    @frozen public enum Criticality: Hashable {
        case critical
        case noncritical
    }
}
