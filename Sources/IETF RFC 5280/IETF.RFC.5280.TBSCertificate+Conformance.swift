internal import ISO_8824_1
internal import ISO_8825_1

extension IETF.RFC.`5280`.TBSCertificate {
    public var isRFC5280Conformant: Bool {
        guard self.version >= self.minimumRequiredVersion, self.version <= .v3 else { return false }
        guard self.serialNumber.isRFC5280Conformant else { return false }
        guard !self.issuer.isEmpty, self.issuer.isRFC5280Conformant, self.subject.isRFC5280Conformant else { return false }
        guard self.validity.notBefore.isRFC5280Conformant, self.validity.notAfter.isRFC5280Conformant else { return false }
        guard self.issuerUniqueID == nil, self.subjectUniqueID == nil else { return false }
        guard self.extensions.hasDistinctIdentifiers else { return false }
        do throws(ISO.`8824`.`1`.Error) {
            return try self.extensionsAreRFC5280Conformant()
        } catch {
            return false
        }
    }

    private func extensionsAreRFC5280Conformant() throws(ISO.`8824`.`1`.Error) -> Bool {
        typealias ID = IETF.RFC.`5280`.Extension.ID
        let usage = try self.extensions.first(identified: ID.keyUsage).map { (found: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.`1`.Error) in
            try IETF.RFC.`5280`.KeyUsage(found)
        }
        let constraints = try self.extensions.first(identified: ID.basicConstraints).map { (found: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.`1`.Error) in
            try IETF.RFC.`5280`.BasicConstraints(found)
        }
        let isAuthority = constraints?.isCA ?? false

        if let usage, usage.rawValue == 0 || (usage.keyCertSign && !isAuthority) { return false }
        if constraints?.pathLenConstraint != nil, !isAuthority || !(usage?.keyCertSign ?? false) { return false }

        if self.subject.isEmpty {
            if isAuthority || usage?.cRLSign ?? false { return false }
            guard self.extensions.first(identified: ID.subjectAlternativeName)?.critical ?? false else { return false }
        }

        if isAuthority, self.extensions.first(identified: ID.subjectKeyIdentifier) == nil { return false }
        if !self.issuer.matches(self.subject), self.signature.algorithm != IETF.RFC.`5280`.AlgorithmIdentifier.unsigned,
            self.extensions.first(identified: ID.authorityKeyIdentifier) == nil
        {
            return false
        }

        let mustBeCriticalConstraints = isAuthority && (usage?.keyCertSign ?? true)
        for found in self.extensions {
            switch found.extnID {
            case ID.authorityKeyIdentifier:
                let identifier = try IETF.RFC.`5280`.AuthorityKeyIdentifier(found)
                if found.critical || !identifier.isRFC5280Conformant { return false }

            case ID.subjectKeyIdentifier:
                _ = try IETF.RFC.`5280`.SubjectKeyIdentifier(found)
                if found.critical { return false }

            case ID.basicConstraints:
                if mustBeCriticalConstraints, !found.critical { return false }

            case ID.certificatePolicies:
                let policies = try IETF.RFC.`5280`.CertificatePolicies(found)
                if !policies.isRFC5280Conformant { return false }
                for qualifier in policies.policies.flatMap({ $0.policyQualifiers ?? [] }) {
                    guard try qualifier.holdsConformantValue() else { return false }
                }

            case ID.policyMappings:
                if !(try IETF.RFC.`5280`.PolicyMappings(found)).isRFC5280Conformant { return false }

            case ID.subjectAlternativeName:
                if !(try IETF.RFC.`5280`.SubjectAlternativeName(found)).isRFC5280Conformant { return false }

            case ID.issuerAlternativeName:
                if !(try IETF.RFC.`5280`.IssuerAlternativeName(found)).isRFC5280Conformant { return false }

            case ID.subjectDirectoryAttributes:
                _ = try IETF.RFC.`5280`.SubjectDirectoryAttributes(found)
                if found.critical { return false }

            case ID.nameConstraints:
                let names = try IETF.RFC.`5280`.NameConstraints(found)
                if !found.critical || !isAuthority || !names.isRFC5280Conformant { return false }

            case ID.policyConstraints:
                _ = try IETF.RFC.`5280`.PolicyConstraints(found)
                if !found.critical { return false }

            case ID.extendedKeyUsage:
                _ = try IETF.RFC.`5280`.ExtendedKeyUsage(found)

            case ID.cRLDistributionPoints:
                if !self.hasConformantDistribution(try IETF.RFC.`5280`.CRLDistributionPoints(found)) { return false }

            case ID.inhibitAnyPolicy:
                _ = try IETF.RFC.`5280`.InhibitAnyPolicy(found)
                if !found.critical { return false }

            case ID.freshestCRL:
                let freshest = try IETF.RFC.`5280`.FreshestCRL(found)
                if found.critical || !freshest.isRFC5280Conformant { return false }

            case ID.authorityInformationAccess:
                let access = try IETF.RFC.`5280`.AuthorityInformationAccess(found)
                if found.critical || !access.descriptions.allSatisfy({ $0.isRFC5280Conformant }) { return false }

            case ID.subjectInformationAccess:
                let access = try IETF.RFC.`5280`.SubjectInformationAccess(found)
                if found.critical || !access.descriptions.allSatisfy({ $0.isRFC5280Conformant }) { return false }

            case ID.noRevAvail:
                _ = try ISO.`8824`.`1`.Null(derEncoded: found.extnValue.bytes)
                if found.critical { return false }
                guard try self.permitsNoRevAvail() else { return false }

            case ID.ocspNoCheck:
                _ = try ISO.`8824`.`1`.Null(derEncoded: found.extnValue.bytes)

            default:
                continue
            }
        }
        return true
    }

    private func hasConformantDistribution(_ points: IETF.RFC.`5280`.CRLDistributionPoints) -> Bool {
        guard points.isRFC5280Conformant else { return false }
        let namesItself = points.distributionPoints.contains { point in
            point.cRLIssuer?.contains { $0.matches(.directoryName(self.issuer)) } == true
        }
        if namesItself { return false }
        return points.distributionPoints.contains { $0.reasons?.coversAllReasons ?? true }
    }
}

extension [IETF.RFC.`5280`.Extension] {
    var hasDistinctIdentifiers: Bool {
        var seen: Set<ISO.`8824`.`1`.ObjectIdentifier> = []
        return self.allSatisfy { seen.insert($0.extnID).inserted }
    }

    func first(identified identifier: ISO.`8824`.`1`.ObjectIdentifier) -> IETF.RFC.`5280`.Extension? {
        self.first { $0.extnID == identifier }
    }
}
