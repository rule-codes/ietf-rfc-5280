extension PKITS {
    enum Policy {}
}

extension PKITS.Policy {
    struct Case {
        let number: String
        let isValid: Bool
        let path: [String]
        var acceptable: [Int] = [0]
        var requiresExplicitPolicy = false
        var inhibitsPolicyMapping = false
        var inhibitsAnyPolicy = false
        var policies: [Int] = []
    }
}
