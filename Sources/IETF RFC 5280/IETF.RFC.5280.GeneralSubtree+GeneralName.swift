extension IETF.RFC.`5280`.GeneralSubtree {
    public func contains(_ name: IETF.RFC.`5280`.GeneralName) -> Bool {
        self.relation(to: name) == .inside
    }

    public func overlaps(_ name: IETF.RFC.`5280`.GeneralName) -> Bool {
        self.relation(to: name) != .outside
    }

    private func relation(to name: IETF.RFC.`5280`.GeneralName) -> Relation {
        guard self.base.isSameForm(as: name) else { return .outside }
        guard self.isRFC5280Conformant else { return .unclear }
        switch (self.base, name) {
        case (.directoryName(let base), .directoryName(let name)):
            return name.relation(to: base)

        case (.dNSName(let base), .dNSName):
            return IETF.RFC.`5280`.NameConstraints.DNSName.relation(of: name, to: base)

        case (.rfc822Name(let base), .rfc822Name(let name)):
            return IETF.RFC.`5280`.NameConstraints.RFC822Name.relation(of: name, to: base)

        case (.uniformResourceIdentifier(let base), .uniformResourceIdentifier(let name)):
            return IETF.RFC.`5280`.NameConstraints.URI.relation(of: name, to: base)

        case (.iPAddress(let base), .iPAddress(let name)):
            return IETF.RFC.`5280`.NameConstraints.IPAddress.relation(of: name, to: base)

        default:
            return .unclear
        }
    }
}
