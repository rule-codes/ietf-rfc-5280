extension IETF.RFC.`5280`.CRLNumber: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        let left = lhs.bytes.drop { $0 == 0 }
        let right = rhs.bytes.drop { $0 == 0 }
        guard left.count == right.count else { return left.count < right.count }
        return left.lexicographicallyPrecedes(right)
    }
}
