extension IETF.RFC.`5280`.Revocation {
    @frozen public enum Status: Hashable {
        case unrevoked
        case undetermined
        case revoked(IETF.RFC.`5280`.CRLReason)
    }
}
