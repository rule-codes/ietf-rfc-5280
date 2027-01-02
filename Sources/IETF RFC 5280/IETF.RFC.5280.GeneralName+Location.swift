internal import IETF_RFC_3986
internal import ISO_8824_1

extension IETF.RFC.`5280`.GeneralName {
    var isLocation: Bool {
        guard case .uniformResourceIdentifier(let name) = self else { return true }
        guard let uri = Self.uri(name) else { return false }
        return uri.scheme?.value != "ldap" || !Self.attributes(of: uri).isEmpty
    }

    var isListLocation: Bool {
        guard self.isLocation else { return false }
        guard case .uniformResourceIdentifier(let name) = self, let uri = Self.uri(name) else { return true }
        return uri.scheme?.value != "ldap" || !Self.attributes(of: uri).contains(",")
    }

    private static func attributes(of uri: IETF.RFC.`3986`.URI) -> Substring {
        guard uri.path.segments.contains(where: { !$0.isEmpty }), let query = uri.query else { return "" }
        return query.string.prefix { $0 != "?" }
    }
}

extension IETF.RFC.`5280`.AccessDescription {
    public var isRFC5280Conformant: Bool {
        self.accessLocation.isLocation
    }
}

extension IETF.RFC.`5280`.DistributionPoint.Name {
    var isListLocation: Bool {
        switch self {
        case .fullName(let names): names.allSatisfy { $0.isListLocation }
        case .nameRelativeToCRLIssuer: true
        }
    }
}
