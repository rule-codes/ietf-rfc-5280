extension IETF.RFC.`5280`.GeneralSubtree {
    enum Relation: Hashable {
        case inside
        case outside
        case unclear
    }
}
