extension IETF.RFC.`5280`.ReasonFlags {
    public static let all = Self(rawValue: 0x7F80)

    public func union(_ other: Self) -> Self {
        Self(rawValue: self.rawValue | other.rawValue)
    }

    public func intersection(_ other: Self) -> Self {
        Self(rawValue: self.rawValue & other.rawValue)
    }

    public func isSubset(of other: Self) -> Bool {
        self.rawValue & ~other.rawValue == 0
    }
}
