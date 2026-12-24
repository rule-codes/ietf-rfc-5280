extension IETF.RFC.`5280`.Revocation {
    @frozen public enum Deltas: Hashable {
        case applied
        case ignored
    }
}
