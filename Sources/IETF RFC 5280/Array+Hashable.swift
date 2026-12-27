extension Array where Element: Hashable {
    func isPermutation(of other: Self) -> Bool {
        guard self.count == other.count else { return false }
        var remaining: [Element: Int] = [:]
        for element in self {
            remaining[element, default: 0] &+= 1
        }
        for element in other {
            guard let count = remaining[element] else { return false }
            remaining[element] = count > 1 ? count - 1 : nil
        }
        return remaining.isEmpty
    }
}
