import Cardinal
import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.Path.Policy Tests` {}

extension `IETF.RFC.5280.Path.Policy Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct Integration {}
    }
}

private typealias Identifier = ISO.`8824`.`1`.ObjectIdentifier

private let anyPolicy = IETF.RFC.`5280`.PolicyInformation.ID.anyPolicy
private let gold: Identifier = [1, 3, 6, 1, 4, 1, 55555, 2, 1]
private let silver: Identifier = [1, 3, 6, 1, 4, 1, 55555, 2, 2]
private let white: Identifier = [1, 3, 6, 1, 4, 1, 55555, 2, 3]

private func policy(_ number: Int) -> Identifier {
    switch number {
    case 1: [2, 16, 840, 1, 101, 3, 2, 1, 48, 1]
    case 2: [2, 16, 840, 1, 101, 3, 2, 1, 48, 2]
    case 3: [2, 16, 840, 1, 101, 3, 2, 1, 48, 3]
    case 4: [2, 16, 840, 1, 101, 3, 2, 1, 48, 4]
    case 5: [2, 16, 840, 1, 101, 3, 2, 1, 48, 5]
    case 6: [2, 16, 840, 1, 101, 3, 2, 1, 48, 6]
    default: anyPolicy
    }
}

private func time() throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Time {
    try IETF.RFC.`5280`.Time(
        ISO.`8824`.`1`.GeneralizedTime(year: 2027, month: 1, day: 1, hours: 12, minutes: 0, seconds: 0, fractionalSeconds: 0)
    )
}

private func certificate(_ bytes: [UInt8]) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Certificate {
    try IETF.RFC.`5280`.Certificate(derEncoded: bytes)
}

private func name(_ unit: String) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Name {
    let value = try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.UTF8String(unit))
    return IETF.RFC.`5280`.Name([
        IETF.RFC.`5280`.RelativeDistinguishedName([IETF.RFC.`5280`.AttributeTypeAndValue(type: [2, 5, 4, 11], value: value)])
    ])
}

private func asserting(
    _ policies: Identifier...,
    criticality: IETF.RFC.`5280`.Extension.Criticality = .noncritical
) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Extension {
    let information = policies.map { IETF.RFC.`5280`.PolicyInformation(policyIdentifier: $0) }
    return try IETF.RFC.`5280`.CertificatePolicies(information).makeExtension(criticality: criticality)
}

private func mapping(_ pairs: (Identifier, Identifier)...) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Extension {
    let mappings = pairs.map { IETF.RFC.`5280`.PolicyMappings.Mapping(issuerDomainPolicy: $0.0, subjectDomainPolicy: $0.1) }
    return try IETF.RFC.`5280`.PolicyMappings(mappings).makeExtension()
}

private func path(_ extensions: [[IETF.RFC.`5280`.Extension]]) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Path {
    var issuer = try certificate(Fixture.root).tbsCertificate.subject
    var certificates: [IETF.RFC.`5280`.Certificate] = []
    certificates.reserveCapacity(extensions.count)
    for (index, added) in extensions.enumerated() {
        let source = try certificate(Fixture.leaf)
        var tbs = source.tbsCertificate
        let subject = try name("\(index)")
        tbs.issuer = issuer
        tbs.subject = subject
        tbs.extensions = added
        if index != extensions.indices.last {
            tbs.extensions.append(try IETF.RFC.`5280`.BasicConstraints(isCA: true).makeExtension())
        }
        certificates.append(
            try IETF.RFC.`5280`.Certificate(
                tbsCertificate: tbs,
                signatureAlgorithm: source.signatureAlgorithm,
                signatureValue: source.signatureValue
            )
        )
        issuer = subject
    }
    return IETF.RFC.`5280`.Path(certificates)
}

private func validate(
    _ path: IETF.RFC.`5280`.Path,
    policy: IETF.RFC.`5280`.Path.Policy = IETF.RFC.`5280`.Path.Policy()
) throws -> IETF.RFC.`5280`.Path.Output {
    let anchor = try #require(IETF.RFC.`5280`.TrustAnchor(try certificate(Fixture.root)))
    return try path.validate(from: anchor, at: try time(), policy: policy) { _, _ in true }
}

extension `IETF.RFC.5280.Path.Policy Tests`.Test.Unit {
    @Test(.tags(.`section 6.1.1`, .`section 6.1.2`))
    func `The defaults accept any policy and require none`() throws {
        let output = try validate(try path([[], []]))
        #expect(output.authorityConstrainedPolicies == [])
        #expect(output.userConstrainedPolicies == [])
    }

    @Test(.tags(.`section 6.1.1`))
    func `A required explicit policy refuses a path without one`() throws {
        let chain = try path([[], []])
        #expect(throws: IETF.RFC.`5280`.Path.Error.policy(certificate: 0)) {
            try validate(chain, policy: IETF.RFC.`5280`.Path.Policy(requiresExplicitPolicy: true))
        }
    }

    @Test(.tags(.`section 4.2.1.11`, .`section 6.1.4`))
    func `A certificate authority with requireExplicitPolicy zero needs a policy below it`() throws {
        let constraint = try IETF.RFC.`5280`.PolicyConstraints(requireExplicitPolicy: .zero)
            .makeExtension(criticality: .noncritical)
        let chain = try path([[constraint], []])
        #expect(throws: IETF.RFC.`5280`.Path.Error.policy(certificate: 1)) {
            try validate(chain)
        }
    }

    @Test(.tags(.`section 4.2.1.4`, .`section 6.1.1`, .`section 6.1.5`))
    func `The acceptable policies narrow the policies of the path`() throws {
        let chain = try path([[try asserting(gold, silver)], [try asserting(gold, silver)]])
        let output = try validate(chain, policy: IETF.RFC.`5280`.Path.Policy(acceptable: [silver, white]))
        #expect(output.authorityConstrainedPolicies == [gold, silver])
        #expect(output.userConstrainedPolicies == [silver])
    }

    @Test(.tags(.`section 4.2.1.5`, .`section 6.1.6`))
    func `A mapped policy is named in the domain of the trust anchor`() throws {
        let chain = try path([[try asserting(gold), try mapping((gold, silver))], [try asserting(silver)]])
        let output = try validate(chain, policy: IETF.RFC.`5280`.Path.Policy(acceptable: [gold]))
        #expect(output.userConstrainedPolicies == [gold])
    }

    @Test(.tags(.`section 6.1.1`, .`section 6.1.4`))
    func `Inhibited policy mapping removes the mapped policy`() throws {
        let chain = try path([[try asserting(gold), try mapping((gold, silver))], [try asserting(silver)]])
        let output = try validate(chain, policy: IETF.RFC.`5280`.Path.Policy(inhibitsPolicyMapping: true))
        #expect(output.authorityConstrainedPolicies == [])
    }

    @Test(.tags(.`section 4.2.1.14`, .`section 6.1.1`, .`section 6.1.3`))
    func `An inhibited anyPolicy matches nothing`() throws {
        let chain = try path([[try asserting(anyPolicy)], [try asserting(gold)]])
        #expect(try validate(chain).authorityConstrainedPolicies == [gold])
        let inhibited = IETF.RFC.`5280`.Path.Policy(inhibitsAnyPolicy: true)
        #expect(try validate(chain, policy: inhibited).authorityConstrainedPolicies == [])
    }

    @Test(.tags(.`section 6.1.4`))
    func `A mapping of anyPolicy is refused`() throws {
        let chain = try path([[try asserting(gold), try mapping((gold, anyPolicy))], [try asserting(gold)]])
        #expect(throws: IETF.RFC.`5280`.Path.Error.anyPolicyMapping(certificate: 0)) {
            try validate(chain)
        }
    }

    @Test
    func `A policy named twice is refused`() throws {
        let chain = try path([[try asserting(gold, gold)]])
        #expect(throws: IETF.RFC.`5280`.Path.Error.repeatedPolicy(certificate: 0)) {
            try validate(chain)
        }
    }

    @Test(.tags(.`section 4.2.1.4`))
    func `A critical policy with a qualifier of no defined kind is refused`() throws {
        let qualifier = IETF.RFC.`5280`.PolicyQualifierInfo(
            policyQualifierID: white,
            qualifier: try ISO.`8825`.`1`.`Any`(erasing: 1)
        )
        let policies = IETF.RFC.`5280`.CertificatePolicies([
            IETF.RFC.`5280`.PolicyInformation(policyIdentifier: gold, policyQualifiers: [qualifier])
        ])
        let critical = try path([[try policies.makeExtension(criticality: .critical)]])
        #expect(
            throws: IETF.RFC.`5280`.Path.Error.criticalExtension(
                certificate: 0,
                extnID: IETF.RFC.`5280`.Extension.ID.certificatePolicies
            )
        ) {
            try validate(critical)
        }
        let noncritical = try path([[try policies.makeExtension()]])
        #expect(try validate(noncritical).userConstrainedPolicies == [gold])
    }

    @Test(arguments: [
        IETF.RFC.`5280`.Extension.ID.certificatePolicies,
        IETF.RFC.`5280`.Extension.ID.policyMappings,
        IETF.RFC.`5280`.Extension.ID.policyConstraints,
        IETF.RFC.`5280`.Extension.ID.inhibitAnyPolicy,
    ])
    func `The policy extensions are recognized`(extnID: ISO.`8824`.`1`.ObjectIdentifier) {
        #expect(IETF.RFC.`5280`.Path.recognizedExtensions.contains(extnID))
    }

    @Test(.tags(.`section 6.1.3`))
    func `The example of RFC 9618 section 3 stays linear`() throws {
        let authority = [
            try asserting(gold, silver),
            try mapping((gold, gold), (gold, silver), (silver, gold), (silver, silver)),
        ]
        var extensions = Array(repeating: authority, count: 128)
        extensions.append([try asserting(gold, silver)])
        let output = try validate(try path(extensions))
        #expect(output.userConstrainedPolicies == [gold, silver])
    }
}

extension `IETF.RFC.5280.Path.Policy Tests`.Test.Integration {
    @Test(.tags(.`section 4.2.1.11`, .`section 4.2.1.14`, .`section 6`, .`section 6.1`, .`section 6.1.3`), arguments: PKITS.Policy.cases)
    func `The policy cases of PKITS hold`(test: PKITS.Policy.Case) throws {
        let anchor = try #require(IETF.RFC.`5280`.TrustAnchor(try certificate(PKITS.bytes(of: "TrustAnchorRootCertificate"))))
        var certificates: [IETF.RFC.`5280`.Certificate] = []
        certificates.reserveCapacity(test.path.count)
        for name in test.path {
            certificates.append(try certificate(PKITS.bytes(of: name)))
        }
        let inputs = IETF.RFC.`5280`.Path.Policy(
            acceptable: Swift.Set(test.acceptable.map(policy)),
            requiresExplicitPolicy: test.requiresExplicitPolicy,
            inhibitsPolicyMapping: test.inhibitsPolicyMapping,
            inhibitsAnyPolicy: test.inhibitsAnyPolicy
        )
        let now = try time()
        do throws(IETF.RFC.`5280`.Path.Error) {
            let output = try IETF.RFC.`5280`.Path(certificates)
                .validate(from: anchor, at: now, policy: inputs) { _, _ in true }
            #expect(test.isValid, "\(test.number)")
            #expect(output.userConstrainedPolicies == Swift.Set(test.policies.map(policy)), "\(test.number)")
        } catch {
            #expect(!test.isValid, "\(test.number): \(error)")
        }
    }
}

extension `IETF.RFC.5280.Path.Policy Tests`.Test.Unit {
    @Test(.tags(.`section 6.1.5`))
    func `A last certificate with requireExplicitPolicy zero needs a policy itself`() throws {
        let constraint = try IETF.RFC.`5280`.PolicyConstraints(requireExplicitPolicy: .zero).makeExtension(criticality: .noncritical)
        #expect(throws: IETF.RFC.`5280`.Path.Error.policy(certificate: 1)) { try validate(try path([[], [constraint]])) }
        #expect(try validate(try path([[try asserting(gold)], [try asserting(gold), constraint]])).userConstrainedPolicies == [gold])
    }
}

extension `IETF.RFC.5280.Path.Policy Tests`.Test.Unit {
    @Test(.tags(.`section 6.1.2`))
    func `A required policy is refused at the first certificate that does not hold it`() throws {
        let chain = try path([[try asserting(gold)], [try asserting(silver)], [try asserting(silver)]])
        #expect(throws: IETF.RFC.`5280`.Path.Error.policy(certificate: 1)) {
            try validate(chain, policy: IETF.RFC.`5280`.Path.Policy(requiresExplicitPolicy: true))
        }
    }

    @Test(.tags(.`section 6.1.4`))
    func `A mapping holds for a policy that only anyPolicy admits, and not without it`() throws {
        let last = [try asserting(silver)]
        let mapping = try mapping((gold, silver))
        #expect(try validate(try path([[try asserting(anyPolicy), mapping], last])).userConstrainedPolicies == [gold])
        #expect(try validate(try path([[try asserting(white), mapping], last])).userConstrainedPolicies == [])
    }
}
