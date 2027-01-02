internal import Cardinal
public import ISO_8824_1
internal import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct Path: Hashable {
        public var certificates: [IETF.RFC.`5280`.Certificate]

        public init(_ certificates: [IETF.RFC.`5280`.Certificate]) {
            self.certificates = certificates
        }
    }
}

extension IETF.RFC.`5280`.Path {
    public static let recognizedExtensions: [ISO.`8824`.`1`.ObjectIdentifier] = [
        IETF.RFC.`5280`.Extension.ID.basicConstraints,
        IETF.RFC.`5280`.Extension.ID.keyUsage,
        IETF.RFC.`5280`.Extension.ID.extendedKeyUsage,
        IETF.RFC.`5280`.Extension.ID.subjectKeyIdentifier,
        IETF.RFC.`5280`.Extension.ID.authorityKeyIdentifier,
        IETF.RFC.`5280`.Extension.ID.subjectAlternativeName,
        IETF.RFC.`5280`.Extension.ID.issuerAlternativeName,
        IETF.RFC.`5280`.Extension.ID.nameConstraints,
        IETF.RFC.`5280`.Extension.ID.authorityInformationAccess,
        IETF.RFC.`5280`.Extension.ID.cRLDistributionPoints,
        IETF.RFC.`5280`.Extension.ID.freshestCRL,
        IETF.RFC.`5280`.Extension.ID.certificatePolicies,
        IETF.RFC.`5280`.Extension.ID.policyMappings,
        IETF.RFC.`5280`.Extension.ID.policyConstraints,
        IETF.RFC.`5280`.Extension.ID.inhibitAnyPolicy,
        IETF.RFC.`5280`.Extension.ID.noRevAvail,
        IETF.RFC.`5280`.Extension.ID.ocspNoCheck,
    ]

    static let comparisons = 1 << 20

    @discardableResult
    public func validate(
        from anchor: IETF.RFC.`5280`.TrustAnchor,
        at time: IETF.RFC.`5280`.Time,
        within constraints: IETF.RFC.`5280`.NameConstraints? = nil,
        policy: IETF.RFC.`5280`.Path.Policy = IETF.RFC.`5280`.Path.Policy(),
        revocation: (IETF.RFC.`5280`.Certificate, IETF.RFC.`5280`.SubjectPublicKeyInfo) -> IETF.RFC.`5280`.Revocation.Status = { _, _ in .unrevoked },
        verifying signature: (IETF.RFC.`5280`.Certificate, IETF.RFC.`5280`.SubjectPublicKeyInfo) -> Bool
    ) throws(Error) -> Output {
        var following = self.certificates[...]
        guard var certificate = following.popFirst() else {
            throw .empty
        }
        if let validity = anchor.validity {
            guard validity.notBefore <= time else {
                throw .anchorNotYetValid
            }
            guard time <= validity.notAfter else {
                throw .anchorExpired
            }
        }
        var workingPublicKey = anchor.subjectPublicKeyInfo
        var workingIssuerName = anchor.name
        var nameConstraints = [anchor.nameConstraints, constraints].compactMap { $0 }
        var seen = Swift.Set<IETF.RFC.`5280`.TBSCertificate>(minimumCapacity: self.certificates.count)
        var maxPathLength = Cardinal(counting: self.certificates)
        var policies = IETF.RFC.`5280`.Path.Policy.State(policy, length: maxPathLength)
        if let constraint = anchor.pathLenConstraint, constraint < maxPathLength {
            maxPathLength = constraint
        }
        var position = Cardinal.zero
        while true {
            let tbs = certificate.tbsCertificate
            guard seen.insert(tbs).inserted else {
                throw .repeatedCertificate(certificate: position)
            }
            guard !certificate.isUnsigned, signature(certificate, workingPublicKey) else {
                throw .signature(certificate: position)
            }
            guard tbs.validity.notBefore <= time else {
                throw .notYetValid(certificate: position)
            }
            guard time <= tbs.validity.notAfter else {
                throw .expired(certificate: position)
            }
            guard tbs.issuer.matches(workingIssuerName) else {
                throw .issuer(certificate: position)
            }
            if try !Self.skipsRevocation(of: tbs, at: position) {
                switch revocation(certificate, workingPublicKey) {
                case .unrevoked: break
                case .undetermined: throw .revocationUndetermined(certificate: position)
                case .revoked(let reason): throw .revoked(certificate: position, reason: reason)
                }
            }
            try Self.checkExtensions(of: tbs, at: position)
            if following.isEmpty || !certificate.isSelfIssued {
                try Self.checkNames(of: tbs, at: position, against: nameConstraints)
            }
            try policies.process(certificate, at: position, isLast: following.isEmpty)
            let nextPublicKey = Self.publicKey(tbs.subjectPublicKeyInfo, inheriting: workingPublicKey)
            guard let next = following.popFirst() else {
                return try policies.output(after: certificate, at: position, subjectPublicKeyInfo: nextPublicKey)
            }
            try policies.prepare(after: certificate, at: position)
            let basicConstraints = try Self.extensionValue(of: tbs, at: position, identified: IETF.RFC.`5280`.BasicConstraints.extensionID, as: IETF.RFC.`5280`.BasicConstraints.init)
            guard tbs.version >= .v3, let basicConstraints, basicConstraints.isCA else {
                throw .notCertificateAuthority(certificate: position)
            }
            if !certificate.isSelfIssued {
                guard maxPathLength > .zero else {
                    throw .pathLength(certificate: position)
                }
                maxPathLength = maxPathLength.subtract.saturating(.one)
            }
            if let constraint = basicConstraints.pathLenConstraint, constraint < maxPathLength {
                maxPathLength = constraint
            }
            if let keyUsage = try Self.extensionValue(of: tbs, at: position, identified: IETF.RFC.`5280`.KeyUsage.extensionID, as: IETF.RFC.`5280`.KeyUsage.init) {
                guard keyUsage.keyCertSign else {
                    throw .keyCertSign(certificate: position)
                }
            }
            if let constraints = try Self.extensionValue(of: tbs, at: position, identified: IETF.RFC.`5280`.NameConstraints.extensionID, as: IETF.RFC.`5280`.NameConstraints.init) {
                nameConstraints.append(constraints)
            }
            workingPublicKey = nextPublicKey
            workingIssuerName = tbs.subject
            certificate = next
            position = position.add.saturating(.one)
        }
    }
}

extension IETF.RFC.`5280`.Path {
    static func checkExtensions(of tbs: IETF.RFC.`5280`.TBSCertificate, at position: Cardinal) throws(Error) {
        for (index, `extension`) in tbs.extensions.enumerated() {
            guard !tbs.extensions.prefix(index).contains(where: { $0.extnID == `extension`.extnID }) else {
                throw .duplicateExtension(certificate: position, extnID: `extension`.extnID)
            }
            guard `extension`.critical else { continue }
            let isRecognized: Bool
            do throws(ISO.`8824`.`1`.Error) {
                isRecognized = try Self.decodes(`extension`)
            } catch {
                throw .malformedExtension(certificate: position, error)
            }
            guard isRecognized else {
                throw .criticalExtension(certificate: position, extnID: `extension`.extnID)
            }
        }
    }

    private static func decodes(_ found: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.`1`.Error) -> Bool {
        switch found.extnID {
        case IETF.RFC.`5280`.Extension.ID.basicConstraints:
            _ = try IETF.RFC.`5280`.BasicConstraints(found)

        case IETF.RFC.`5280`.Extension.ID.keyUsage:
            _ = try IETF.RFC.`5280`.KeyUsage(found)

        case IETF.RFC.`5280`.Extension.ID.extendedKeyUsage:
            _ = try IETF.RFC.`5280`.ExtendedKeyUsage(found)

        case IETF.RFC.`5280`.Extension.ID.subjectKeyIdentifier:
            _ = try IETF.RFC.`5280`.SubjectKeyIdentifier(found)

        case IETF.RFC.`5280`.Extension.ID.authorityKeyIdentifier:
            _ = try IETF.RFC.`5280`.AuthorityKeyIdentifier(found)

        case IETF.RFC.`5280`.Extension.ID.subjectAlternativeName:
            _ = try IETF.RFC.`5280`.SubjectAlternativeName(found)

        case IETF.RFC.`5280`.Extension.ID.issuerAlternativeName:
            _ = try IETF.RFC.`5280`.IssuerAlternativeName(found)

        case IETF.RFC.`5280`.Extension.ID.nameConstraints:
            _ = try IETF.RFC.`5280`.NameConstraints(found)

        case IETF.RFC.`5280`.Extension.ID.authorityInformationAccess:
            _ = try IETF.RFC.`5280`.AuthorityInformationAccess(found)

        case IETF.RFC.`5280`.Extension.ID.cRLDistributionPoints:
            _ = try IETF.RFC.`5280`.CRLDistributionPoints(found)

        case IETF.RFC.`5280`.Extension.ID.freshestCRL:
            _ = try IETF.RFC.`5280`.FreshestCRL(found)

        case IETF.RFC.`5280`.Extension.ID.certificatePolicies:
            _ = try IETF.RFC.`5280`.CertificatePolicies(found)

        case IETF.RFC.`5280`.Extension.ID.policyMappings:
            _ = try IETF.RFC.`5280`.PolicyMappings(found)

        case IETF.RFC.`5280`.Extension.ID.policyConstraints:
            _ = try IETF.RFC.`5280`.PolicyConstraints(found)

        case IETF.RFC.`5280`.Extension.ID.inhibitAnyPolicy:
            _ = try IETF.RFC.`5280`.InhibitAnyPolicy(found)

        case IETF.RFC.`5280`.Extension.ID.noRevAvail, IETF.RFC.`5280`.Extension.ID.ocspNoCheck:
            _ = try ISO.`8824`.`1`.Null(derEncoded: found.extnValue.bytes)

        default:
            return false
        }
        return true
    }

    private static func skipsRevocation(of tbs: IETF.RFC.`5280`.TBSCertificate, at position: Cardinal) throws(Error) -> Bool {
        let permitsNoRevAvail: Bool
        let skips: Bool
        do throws(ISO.`8824`.`1`.Error) {
            permitsNoRevAvail = try tbs.permitsNoRevAvail()
            skips = try tbs.skipsRevocation()
        } catch {
            throw .malformedExtension(certificate: position, error)
        }
        guard permitsNoRevAvail else {
            throw .noRevAvail(certificate: position)
        }
        return skips
    }

    private static func publicKey(
        _ next: IETF.RFC.`5280`.SubjectPublicKeyInfo,
        inheriting working: IETF.RFC.`5280`.SubjectPublicKeyInfo
    ) -> IETF.RFC.`5280`.SubjectPublicKeyInfo {
        guard next.algorithm.algorithm == working.algorithm.algorithm,
            !Self.states(next.algorithm.parameters),
            Self.states(working.algorithm.parameters)
        else { return next }
        return IETF.RFC.`5280`.SubjectPublicKeyInfo(algorithm: working.algorithm, subjectPublicKey: next.subjectPublicKey)
    }

    private static func states(_ parameters: ISO.`8825`.`1`.`Any`?) -> Bool {
        guard let parameters else { return false }
        do throws(ISO.`8824`.`1`.Error) {
            _ = try ISO.`8824`.`1`.Null(asn1Any: parameters)
            return false
        } catch {
            return true
        }
    }

    private static func checkNames(
        of tbs: IETF.RFC.`5280`.TBSCertificate,
        at position: Cardinal,
        against constraints: [IETF.RFC.`5280`.NameConstraints]
    ) throws(Error) {
        guard !constraints.isEmpty else { return }
        let names = try Self.names(of: tbs, at: position)
        guard !names.isEmpty else { return }
        var remaining = Self.comparisons / names.count
        for constraint in constraints {
            let permitted = constraint.permittedSubtrees?.count ?? 0
            let excluded = constraint.excludedSubtrees?.count ?? 0
            guard permitted <= remaining, excluded <= remaining &- permitted else {
                throw .nameComparisons(certificate: position)
            }
            remaining = remaining &- permitted &- excluded
        }
        for name in names {
            for constraint in constraints {
                guard constraint.permits(name) else {
                    throw .nameNotPermitted(certificate: position, name: name)
                }
                guard !constraint.excludes(name) else {
                    throw .nameExcluded(certificate: position, name: name)
                }
            }
        }
    }

    private static func names(
        of tbs: IETF.RFC.`5280`.TBSCertificate,
        at position: Cardinal
    ) throws(Error) -> [IETF.RFC.`5280`.GeneralName] {
        let subject: [IETF.RFC.`5280`.GeneralName] = tbs.subject.isEmpty ? [] : [.directoryName(tbs.subject)]
        let alternative = try Self.extensionValue(
            of: tbs,
            at: position,
            identified: IETF.RFC.`5280`.SubjectAlternativeName.extensionID,
            as: IETF.RFC.`5280`.SubjectAlternativeName.init
        )
        if let alternative {
            return subject + alternative.names
        }
        var names = subject
        for attribute in tbs.subject.rdnSequence.flatMap({ $0.attributes }) where attribute.type == ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.emailAddress {
            do throws(ISO.`8824`.`1`.Error) {
                names.append(.rfc822Name(try attribute.mailbox))
            } catch {
                throw .malformedName(certificate: position, error)
            }
        }
        return names
    }

    static func extensionValue<Value>(
        of tbs: IETF.RFC.`5280`.TBSCertificate,
        at position: Cardinal,
        identified extnID: ISO.`8824`.`1`.ObjectIdentifier,
        as decode: (IETF.RFC.`5280`.Extension) throws(ISO.`8824`.`1`.Error) -> Value
    ) throws(Error) -> Value? {
        guard let found = tbs.extensions.first(where: { $0.extnID == extnID }) else {
            return nil
        }
        do throws(ISO.`8824`.`1`.Error) {
            return try decode(found)
        } catch {
            throw .malformedExtension(certificate: position, error)
        }
    }
}
