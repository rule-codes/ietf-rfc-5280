internal import Cardinal
internal import ISO_8824_1

extension IETF.RFC.`5280`.Path.Policy {
    struct State {
        private let acceptable: Swift.Set<ISO.`8824`.`1`.ObjectIdentifier>
        private var graph: IETF.RFC.`5280`.Path.Policy.Graph?
        private var explicitPolicy: Cardinal
        private var anyPolicyInhibition: Cardinal
        private var policyMapping: Cardinal

        init(_ policy: IETF.RFC.`5280`.Path.Policy, length: Cardinal) {
            let unconstrained = length.add.saturating(.one)
            self.acceptable = policy.acceptable
            self.graph = IETF.RFC.`5280`.Path.Policy.Graph()
            self.explicitPolicy = policy.requiresExplicitPolicy ? .zero : unconstrained
            self.anyPolicyInhibition = policy.inhibitsAnyPolicy ? .zero : unconstrained
            self.policyMapping = policy.inhibitsPolicyMapping ? .zero : unconstrained
        }
    }
}

extension IETF.RFC.`5280`.Path.Policy.State {
    mutating func process(
        _ certificate: IETF.RFC.`5280`.Certificate,
        at position: Cardinal,
        isLast: Bool
    ) throws(IETF.RFC.`5280`.Path.Error) {
        let policies = try Self.policies(of: certificate.tbsCertificate, at: position)
        if let policies {
            let admitsAnyPolicy = self.anyPolicyInhibition > .zero || (!isLast && certificate.isSelfIssued)
            self.graph?.append(asserting: policies.policies.map { $0.policyIdentifier }, admitsAnyPolicy: admitsAnyPolicy)
        } else {
            self.graph = nil
        }
        if self.graph?.isEmpty == true {
            self.graph = nil
        }
        guard self.explicitPolicy > .zero || self.graph != nil else {
            throw .policy(certificate: position)
        }
    }

    mutating func prepare(
        after certificate: IETF.RFC.`5280`.Certificate,
        at position: Cardinal
    ) throws(IETF.RFC.`5280`.Path.Error) {
        let tbs = certificate.tbsCertificate
        let mappings = try IETF.RFC.`5280`.Path.extensionValue(
            of: tbs,
            at: position,
            identified: IETF.RFC.`5280`.PolicyMappings.extensionID,
            as: IETF.RFC.`5280`.PolicyMappings.init
        )
        if let mappings {
            guard mappings.isRFC5280Conformant else {
                throw .anyPolicyMapping(certificate: position)
            }
            var equivalents: [ISO.`8824`.`1`.ObjectIdentifier: Swift.Set<ISO.`8824`.`1`.ObjectIdentifier>] = [:]
            for mapping in mappings.mappings {
                equivalents[mapping.issuerDomainPolicy, default: []].insert(mapping.subjectDomainPolicy)
            }
            self.graph?.map(equivalents, permitted: self.policyMapping > .zero)
            if self.graph?.isEmpty == true {
                self.graph = nil
            }
        }
        if !certificate.isSelfIssued {
            self.explicitPolicy = self.explicitPolicy.subtract.saturating(.one)
            self.policyMapping = self.policyMapping.subtract.saturating(.one)
            self.anyPolicyInhibition = self.anyPolicyInhibition.subtract.saturating(.one)
        }
        let constraints = try Self.constraints(of: tbs, at: position)
        if let required = constraints?.requireExplicitPolicy, required < self.explicitPolicy {
            self.explicitPolicy = required
        }
        if let inhibited = constraints?.inhibitPolicyMapping, inhibited < self.policyMapping {
            self.policyMapping = inhibited
        }
        let inhibition = try IETF.RFC.`5280`.Path.extensionValue(
            of: tbs,
            at: position,
            identified: IETF.RFC.`5280`.InhibitAnyPolicy.extensionID,
            as: IETF.RFC.`5280`.InhibitAnyPolicy.init
        )
        if let inhibition, inhibition.skipCerts < self.anyPolicyInhibition {
            self.anyPolicyInhibition = inhibition.skipCerts
        }
    }

    consuming func output(
        after certificate: IETF.RFC.`5280`.Certificate,
        at position: Cardinal,
        subjectPublicKeyInfo: IETF.RFC.`5280`.SubjectPublicKeyInfo
    ) throws(IETF.RFC.`5280`.Path.Error) -> IETF.RFC.`5280`.Path.Output {
        self.explicitPolicy = self.explicitPolicy.subtract.saturating(.one)
        if try Self.constraints(of: certificate.tbsCertificate, at: position)?.requireExplicitPolicy == .zero {
            self.explicitPolicy = .zero
        }
        let anyPolicy = IETF.RFC.`5280`.PolicyInformation.ID.anyPolicy
        let authority = self.graph?.authorityConstrainedPolicies ?? []
        let user =
            if self.acceptable.contains(anyPolicy) {
                authority
            } else if authority.contains(anyPolicy) {
                self.acceptable
            } else {
                authority.intersection(self.acceptable)
            }
        guard self.explicitPolicy > .zero || !user.isEmpty else {
            throw .policy(certificate: position)
        }
        return IETF.RFC.`5280`.Path.Output(
            subjectPublicKeyInfo: subjectPublicKeyInfo,
            authorityConstrainedPolicies: authority,
            userConstrainedPolicies: user
        )
    }

    private static func constraints(
        of tbs: IETF.RFC.`5280`.TBSCertificate,
        at position: Cardinal
    ) throws(IETF.RFC.`5280`.Path.Error) -> IETF.RFC.`5280`.PolicyConstraints? {
        try IETF.RFC.`5280`.Path.extensionValue(
            of: tbs,
            at: position,
            identified: IETF.RFC.`5280`.PolicyConstraints.extensionID,
            as: IETF.RFC.`5280`.PolicyConstraints.init
        )
    }

    private static func policies(
        of tbs: IETF.RFC.`5280`.TBSCertificate,
        at position: Cardinal
    ) throws(IETF.RFC.`5280`.Path.Error) -> IETF.RFC.`5280`.CertificatePolicies? {
        let identifier = IETF.RFC.`5280`.CertificatePolicies.extensionID
        let found = try IETF.RFC.`5280`.Path.extensionValue(
            of: tbs,
            at: position,
            identified: identifier,
            as: IETF.RFC.`5280`.CertificatePolicies.init
        )
        guard let found else { return nil }
        guard !found.hasDuplicatePolicies else {
            throw .repeatedPolicy(certificate: position)
        }
        let isCritical = tbs.extensions.contains { $0.extnID == identifier && $0.critical }
        guard !isCritical || found.isRFC5280Conformant else {
            throw .criticalExtension(certificate: position, extnID: identifier)
        }
        return found
    }
}
