import Cardinal
import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.Path Tests` {}

extension `IETF.RFC.5280.Path Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct Integration {}
    }
}

private func certificate(_ bytes: [UInt8]) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Certificate {
    try IETF.RFC.`5280`.Certificate(derEncoded: bytes)
}

private func path(_ fixtures: [[UInt8]]) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Path {
    var certificates: [IETF.RFC.`5280`.Certificate] = []
    certificates.reserveCapacity(fixtures.count)
    for bytes in fixtures {
        certificates.append(try certificate(bytes))
    }
    return IETF.RFC.`5280`.Path(certificates)
}

private func time(_ year: Int, _ month: Int, _ day: Int) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Time {
    try IETF.RFC.`5280`.Time(
        ISO.`8824`.`1`.GeneralizedTime(year: year, month: month, day: day, hours: 12, minutes: 0, seconds: 0, fractionalSeconds: 0)
    )
}

private func testAnchor() throws -> IETF.RFC.`5280`.TrustAnchor {
    try #require(IETF.RFC.`5280`.TrustAnchor(try certificate(Fixture.root)))
}

private func accept(_: IETF.RFC.`5280`.Certificate, _: IETF.RFC.`5280`.SubjectPublicKeyInfo) -> Bool {
    true
}

private func failure(
    of path: IETF.RFC.`5280`.Path,
    from anchor: IETF.RFC.`5280`.TrustAnchor,
    at time: IETF.RFC.`5280`.Time
) -> IETF.RFC.`5280`.Path.Error? {
    do throws(IETF.RFC.`5280`.Path.Error) {
        try path.validate(from: anchor, at: time, verifying: accept)
        return nil
    } catch {
        return error
    }
}

extension `IETF.RFC.5280.Path Tests`.Test.Unit {
    @Test(.tags(.`section 6.1.2`))
    func `An empty path is refused`() throws {
        #expect(failure(of: IETF.RFC.`5280`.Path([]), from: try testAnchor(), at: try time(2027, 1, 1)) == .empty)
    }

    @Test(.tags(.`section 6`, .`section 6.1`))
    func `A chain within its path lengths validates`() throws {
        let chain = try path([Fixture.ca1, Fixture.ca0, Fixture.leaf])
        #expect(failure(of: chain, from: try testAnchor(), at: try time(2027, 1, 1)) == nil)
    }

    @Test(.tags(.`section 4.1.1.3`, .`section 6.1.3`))
    func `Each signature is checked with the key of its issuer`() throws {
        let chain = try path([Fixture.ca1, Fixture.ca0, Fixture.leaf])
        let anchor = try testAnchor()
        var keys: [IETF.RFC.`5280`.SubjectPublicKeyInfo] = []
        try chain.validate(from: anchor, at: try time(2027, 1, 1)) { _, key in
            keys.append(key)
            return true
        }
        #expect(
            keys == [
                anchor.subjectPublicKeyInfo,
                chain.certificates[0].tbsCertificate.subjectPublicKeyInfo,
                chain.certificates[1].tbsCertificate.subjectPublicKeyInfo,
            ]
        )
    }

    @Test(.tags(.`section 6.1.3`))
    func `A signature that does not verify is refused at its certificate`() throws {
        let chain = try path([Fixture.ca1, Fixture.ca0, Fixture.leaf])
        let refused = chain.certificates[1]
        #expect(throws: IETF.RFC.`5280`.Path.Error.signature(certificate: 1)) {
            try chain.validate(from: try testAnchor(), at: try time(2027, 1, 1)) { certificate, _ in
                certificate != refused
            }
        }
    }

    @Test(.tags(.`section 6.1.3`))
    func `A certificate outside its validity is refused`() throws {
        let anchor = IETF.RFC.`5280`.TrustAnchor(subject: try certificate(Fixture.root))
        #expect(failure(of: try path([Fixture.expired]), from: anchor, at: try time(2027, 1, 1)) == .expired(certificate: 0))
        #expect(failure(of: try path([Fixture.expired]), from: anchor, at: try time(2026, 3, 1)) == nil)
        #expect(failure(of: try path([Fixture.ca1, Fixture.ca0, Fixture.leaf]), from: anchor, at: try time(2025, 1, 1)) == .notYetValid(certificate: 0))
    }

    @Test(.tags(.`section 6.1.3`))
    func `A certificate whose issuer is not the working issuer name is refused`() throws {
        #expect(failure(of: try path([Fixture.ca0, Fixture.leaf]), from: try testAnchor(), at: try time(2027, 1, 1)) == .issuer(certificate: 0))
        #expect(failure(of: try path([Fixture.ca1, Fixture.leaf]), from: try testAnchor(), at: try time(2027, 1, 1)) == .issuer(certificate: 1))
    }

    @Test(.tags(.`section 4.2.1.9`, .`section 6.1.4`))
    func `A pathLenConstraint of zero allows no further CA below`() throws {
        let chain = try path([Fixture.ca1, Fixture.ca0, Fixture.ca0b, Fixture.leafb])
        #expect(failure(of: chain, from: try testAnchor(), at: try time(2027, 1, 1)) == .pathLength(certificate: 2))
    }

    @Test(.tags(.`section 4.2.1.9`, .`section 6.1.4`))
    func `An intermediate without cA is refused`() throws {
        let chain = try path([Fixture.notca, Fixture.leafd])
        #expect(failure(of: chain, from: try testAnchor(), at: try time(2027, 1, 1)) == .notCertificateAuthority(certificate: 0))
    }

    @Test(.tags(.`section 4.2.1.3`, .`section 6.1.4`))
    func `An intermediate whose keyUsage lacks keyCertSign is refused`() throws {
        let chain = try path([Fixture.canosign, Fixture.leafc])
        #expect(failure(of: chain, from: try testAnchor(), at: try time(2027, 1, 1)) == .keyCertSign(certificate: 0))
    }

    @Test(.tags(.`section 4.2`, .`section 6`, .`section 6.1`, .`section 6.1.4`, .`section 6.1.5`))
    func `An unknown critical extension is refused`() throws {
        let chain = try path([Fixture.unknowncrit])
        #expect(
            failure(of: chain, from: try testAnchor(), at: try time(2027, 1, 1))
                == .criticalExtension(certificate: 0, extnID: [1, 3, 6, 1, 4, 1, 55555, 1])
        )
    }
}

extension `IETF.RFC.5280.Path Tests`.Test.Integration {
    @Test(.tags(.`section 6`, .`section 6.1`))
    func `Let's Encrypt R10 validates from ISRG Root X1 within its validity`() throws {
        let anchor = try #require(IETF.RFC.`5280`.TrustAnchor(try certificate(Fixture.isrgRootX1)))
        let chain = try path([Fixture.r10])
        #expect(failure(of: chain, from: anchor, at: try time(2025, 6, 1)) == nil)
        #expect(failure(of: chain, from: anchor, at: try time(2027, 6, 1)) == .expired(certificate: 0))
        #expect(failure(of: chain, from: anchor, at: try time(2024, 1, 1)) == .notYetValid(certificate: 0))
    }

    @Test
    func `Let's Encrypt R10 with pathLenConstraint zero admits no CA below it`() throws {
        let anchor = try #require(IETF.RFC.`5280`.TrustAnchor(try certificate(Fixture.isrgRootX1)))
        var r10 = try certificate(Fixture.r10).tbsCertificate
        r10.subject = try certificate(Fixture.root).tbsCertificate.subject
        let renamed = try IETF.RFC.`5280`.Certificate(
            tbsCertificate: r10,
            signatureAlgorithm: try certificate(Fixture.r10).signatureAlgorithm,
            signatureValue: try certificate(Fixture.r10).signatureValue
        )
        let chain = IETF.RFC.`5280`.Path([renamed, try certificate(Fixture.ca1), try certificate(Fixture.ca0)])
        #expect(failure(of: chain, from: anchor, at: try time(2026, 6, 1)) == .pathLength(certificate: 1))
    }

    @Test(.tags(.`section 6.1.1`))
    func `A trust anchor taken from another root refuses R10`() throws {
        let chain = try path([Fixture.r10])
        #expect(failure(of: chain, from: IETF.RFC.`5280`.TrustAnchor(subject: try certificate(Fixture.root)), at: try time(2025, 6, 1)) == .issuer(certificate: 0))
    }
}

private func name(_ units: String...) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Name {
    var names: [IETF.RFC.`5280`.RelativeDistinguishedName] = []
    for unit in units {
        let value = try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.UTF8String(unit))
        names.append(IETF.RFC.`5280`.RelativeDistinguishedName([IETF.RFC.`5280`.AttributeTypeAndValue(type: [2, 5, 4, 11], value: value)]))
    }
    return IETF.RFC.`5280`.Name(names)
}

private func issued(
    _ subject: IETF.RFC.`5280`.Name,
    by issuer: IETF.RFC.`5280`.Name,
    from fixture: [UInt8],
    constraints: IETF.RFC.`5280`.NameConstraints? = nil,
    criticality: IETF.RFC.`5280`.Extension.Criticality = .critical,
    alternatives: [IETF.RFC.`5280`.GeneralName] = []
) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Certificate {
    let source = try certificate(fixture)
    var tbs = source.tbsCertificate
    tbs.issuer = issuer
    tbs.subject = subject
    tbs.extensions.removeAll { $0.extnID == IETF.RFC.`5280`.Extension.ID.subjectAlternativeName }
    if let constraints {
        tbs.extensions.append(try constraints.makeExtension(criticality: criticality))
    }
    if !alternatives.isEmpty {
        tbs.extensions.append(try IETF.RFC.`5280`.SubjectAlternativeName(alternatives).makeExtension())
    }
    return try IETF.RFC.`5280`.Certificate(
        tbsCertificate: tbs,
        signatureAlgorithm: source.signatureAlgorithm,
        signatureValue: source.signatureValue
    )
}

private func failure(
    under constraints: IETF.RFC.`5280`.NameConstraints,
    criticality: IETF.RFC.`5280`.Extension.Criticality = .critical,
    subject: IETF.RFC.`5280`.Name,
    alternatives: [IETF.RFC.`5280`.GeneralName] = []
) throws -> IETF.RFC.`5280`.Path.Error? {
    let authority = try name("authority")
    let anchor = try testAnchor()
    let chain = IETF.RFC.`5280`.Path([
        try issued(authority, by: anchor.name, from: Fixture.ca1, constraints: constraints, criticality: criticality),
        try issued(subject, by: authority, from: Fixture.leaf, alternatives: alternatives),
    ])
    return failure(of: chain, from: anchor, at: try time(2027, 1, 1))
}

private func permitted(_ names: IETF.RFC.`5280`.GeneralName...) -> IETF.RFC.`5280`.NameConstraints {
    IETF.RFC.`5280`.NameConstraints(permittedSubtrees: names.map { IETF.RFC.`5280`.GeneralSubtree(base: $0) })
}

private func excluded(_ names: IETF.RFC.`5280`.GeneralName...) -> IETF.RFC.`5280`.NameConstraints {
    IETF.RFC.`5280`.NameConstraints(excludedSubtrees: names.map { IETF.RFC.`5280`.GeneralSubtree(base: $0) })
}

extension `IETF.RFC.5280.Path Tests`.Test.Unit {
    @Test
    func `Name constraints are a recognized extension`() {
        #expect(IETF.RFC.`5280`.Path.recognizedExtensions.contains(IETF.RFC.`5280`.Extension.ID.nameConstraints))
    }

    @Test(arguments: [IETF.RFC.`5280`.Extension.Criticality.critical, .noncritical])
    func `Name constraints apply whether or not they are critical`(criticality: IETF.RFC.`5280`.Extension.Criticality) throws {
        let inside: IETF.RFC.`5280`.GeneralName = .dNSName("host.example.com")
        let outside: IETF.RFC.`5280`.GeneralName = .dNSName("host.example.org")
        let constraints = permitted(.dNSName("example.com"))
        #expect(try failure(under: constraints, criticality: criticality, subject: try name("a"), alternatives: [inside]) == nil)
        #expect(
            try failure(under: constraints, criticality: criticality, subject: try name("a"), alternatives: [inside, outside])
                == .nameNotPermitted(certificate: 1, name: outside)
        )
    }

    @Test(.tags(.`section 4.2.1.10`, .`section 6.1.3`))
    func `An excluded name is refused where it is also permitted`() throws {
        let host: IETF.RFC.`5280`.GeneralName = .dNSName("bad.example.com")
        var constraints = permitted(.dNSName("example.com"))
        constraints.excludedSubtrees = [IETF.RFC.`5280`.GeneralSubtree(base: host)]
        #expect(try failure(under: constraints, subject: try name("a"), alternatives: [host]) == .nameExcluded(certificate: 1, name: host))
    }

    @Test(.tags(.`section 4.2.1.10`))
    func `The subject is held to directory name constraints`() throws {
        let unit = try name("unit")
        let inside = try name("unit", "a")
        let outside = try name("other", "a")
        #expect(try failure(under: permitted(.directoryName(unit)), subject: inside) == nil)
        #expect(
            try failure(under: permitted(.directoryName(unit)), subject: outside)
                == .nameNotPermitted(certificate: 1, name: .directoryName(outside))
        )
        #expect(
            try failure(under: excluded(.directoryName(unit)), subject: inside)
                == .nameExcluded(certificate: 1, name: .directoryName(inside))
        )
        #expect(try failure(under: permitted(.directoryName(unit)), subject: IETF.RFC.`5280`.Name([]), alternatives: [.dNSName("a.com")]) == nil)
    }

    @Test(.tags(.`section 4.2.1.10`))
    func `A mailbox in the subject counts only without a subject alternative name`() throws {
        let value = try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.IA5String("a@example.org"))
        let subject = IETF.RFC.`5280`.Name([
            IETF.RFC.`5280`.RelativeDistinguishedName([IETF.RFC.`5280`.AttributeTypeAndValue(type: [1, 2, 840, 113549, 1, 9, 1], value: value)])
        ])
        let constraints = permitted(.rfc822Name("example.com"))
        #expect(
            try failure(under: constraints, subject: subject)
                == .nameNotPermitted(certificate: 1, name: .rfc822Name("a@example.org"))
        )
        #expect(try failure(under: constraints, subject: subject, alternatives: [.dNSName("example.org")]) == nil)
    }

    @Test
    func `A mailbox in the subject that is no text is malformed`() throws {
        let subject = IETF.RFC.`5280`.Name([
            IETF.RFC.`5280`.RelativeDistinguishedName([
                IETF.RFC.`5280`.AttributeTypeAndValue(type: [1, 2, 840, 113549, 1, 9, 1], value: try ISO.`8825`.`1`.`Any`(erasing: 5))
            ])
        ])
        let found = try failure(under: permitted(.rfc822Name("example.com")), subject: subject)
        guard case .malformedName(certificate: 1, _) = found else {
            Issue.record("expected malformedName, found \(String(describing: found))")
            return
        }
    }

    @Test(.tags(.`section 6.1.4`))
    func `The permitted names of two authorities are intersected and their excluded names joined`() throws {
        let anchor = try testAnchor()
        let upper = try name("upper")
        let lower = try name("lower")
        var first = permitted(.dNSName("example.com"), .dNSName("example.org"))
        first.excludedSubtrees = [IETF.RFC.`5280`.GeneralSubtree(base: .dNSName("a.example.com"))]
        var second = permitted(.dNSName("example.com"), .dNSName("example.net"))
        second.excludedSubtrees = [IETF.RFC.`5280`.GeneralSubtree(base: .dNSName("b.example.com"))]
        func found(_ host: ISO.`8824`.`1`.IA5String) throws -> IETF.RFC.`5280`.Path.Error? {
            let chain = IETF.RFC.`5280`.Path([
                try issued(upper, by: anchor.name, from: Fixture.ca1, constraints: first),
                try issued(lower, by: upper, from: Fixture.ca0, constraints: second),
                try issued(try name("a"), by: lower, from: Fixture.leaf, alternatives: [.dNSName(host)]),
            ])
            return failure(of: chain, from: anchor, at: try time(2027, 1, 1))
        }
        #expect(try found("c.example.com") == nil)
        #expect(try found("example.org") == .nameNotPermitted(certificate: 2, name: .dNSName("example.org")))
        #expect(try found("example.net") == .nameNotPermitted(certificate: 2, name: .dNSName("example.net")))
        #expect(try found("a.example.com") == .nameExcluded(certificate: 2, name: .dNSName("a.example.com")))
        #expect(try found("b.example.com") == .nameExcluded(certificate: 2, name: .dNSName("b.example.com")))
    }

    @Test(.tags(.`section 4.2.1.10`, .`section 6.1.3`))
    func `A self-issued certificate is excepted in the middle of a path and not at its end`() throws {
        let anchor = try testAnchor()
        let authority = try name("authority")
        let constraints = permitted(.directoryName(try name("unit")))
        let first = try issued(authority, by: anchor.name, from: Fixture.ca1, constraints: constraints)
        let again = try issued(authority, by: authority, from: Fixture.ca0)
        let leaf = try issued(try name("unit", "a"), by: authority, from: Fixture.leaf)
        let time = try time(2027, 1, 1)
        #expect(failure(of: IETF.RFC.`5280`.Path([first, again, leaf]), from: anchor, at: time) == nil)
        #expect(
            failure(of: IETF.RFC.`5280`.Path([first, again]), from: anchor, at: time)
                == .nameNotPermitted(certificate: 1, name: .directoryName(authority))
        )
    }

    @Test(.tags(.`section 4.2.1.10`))
    func `A constraint on a form that is not matched refuses only a path with such a name`() throws {
        let identifier: IETF.RFC.`5280`.GeneralName = .registeredID([1, 2, 3])
        #expect(try failure(under: permitted(identifier), subject: try name("a"), alternatives: [.dNSName("a.com")]) == nil)
        #expect(try failure(under: excluded(identifier), subject: try name("a"), alternatives: [.dNSName("a.com")]) == nil)
        #expect(
            try failure(under: permitted(identifier), subject: try name("a"), alternatives: [identifier])
                == .nameNotPermitted(certificate: 1, name: identifier)
        )
        #expect(
            try failure(under: excluded(identifier), subject: try name("a"), alternatives: [.registeredID([1, 2, 4])])
                == .nameExcluded(certificate: 1, name: .registeredID([1, 2, 4]))
        )
    }
}

extension `IETF.RFC.5280.Path Tests`.Test.Integration {
    @Test(.tags(.`section 6`, .`section 6.1`, .`section 6.1.3`), arguments: PKITS.cases)
    func `The name constraint cases of PKITS hold`(test: PKITS.Case) throws {
        let anchor = try #require(IETF.RFC.`5280`.TrustAnchor(try certificate(PKITS.bytes(of: "TrustAnchorRootCertificate"))))
        let found = failure(of: try path(test.path.map(PKITS.bytes)), from: anchor, at: try time(2026, 1, 1))
        switch found {
        case nil:
            #expect(test.isValid)

        case .nameNotPermitted(certificate: let position, _), .nameExcluded(certificate: let position, _):
            #expect(!test.isValid)
            #expect(position == Cardinal(UInt(test.path.dropFirst().count)))

        case .some(let error):
            Issue.record("\(error)")
        }
    }
}

private func changed(
    _ fixture: [UInt8],
    _ change: (inout IETF.RFC.`5280`.TBSCertificate) throws(ISO.`8824`.`1`.Error) -> Void
) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Certificate {
    let source = try certificate(fixture)
    var tbs = source.tbsCertificate
    try change(&tbs)
    return try IETF.RFC.`5280`.Certificate(
        tbsCertificate: tbs,
        signatureAlgorithm: source.signatureAlgorithm,
        signatureValue: source.signatureValue
    )
}

private func leaf(
    extensions: [IETF.RFC.`5280`.Extension] = []
) throws -> IETF.RFC.`5280`.Certificate {
    let anchor = try testAnchor()
    return try changed(Fixture.leaf) { tbs throws(ISO.`8824`.`1`.Error) in
        tbs.issuer = anchor.name
        tbs.extensions = extensions
    }
}

private func mailbox(_ address: String) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.GeneralName {
    .otherName(
        IETF.RFC.`5280`.OtherName(
            typeID: [1, 3, 6, 1, 5, 5, 7, 8, 9],
            value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.UTF8String(address))
        )
    )
}

private func pkitsFailure(_ test: PKITS.Case) throws -> IETF.RFC.`5280`.Path.Error? {
    let anchor = try #require(IETF.RFC.`5280`.TrustAnchor(try certificate(PKITS.bytes(of: "TrustAnchorRootCertificate"))))
    return failure(of: try path(test.path.map(PKITS.bytes)), from: anchor, at: try time(2026, 1, 1))
}

extension `IETF.RFC.5280.Path Tests`.Test.Integration {
    @Test(.tags(.`section 4.1.2.4`, .`section 6`, .`section 6.1`), arguments: PKITS.nameChainingCases)
    func `The name chaining cases of PKITS hold`(test: PKITS.Case) throws {
        switch try pkitsFailure(test) {
        case nil:
            #expect(test.isValid)

        case .issuer:
            #expect(!test.isValid)

        case .some(let error):
            Issue.record("\(error)")
        }
    }

    @Test(.tags(.`section 6`, .`section 6.1`), arguments: PKITS.basicConstraintsCases)
    func `The basic constraints cases of PKITS hold`(test: PKITS.Case) throws {
        switch try pkitsFailure(test) {
        case nil:
            #expect(test.isValid)

        case .notCertificateAuthority, .pathLength:
            #expect(!test.isValid)

        case .some(let error):
            Issue.record("\(error)")
        }
    }

    @Test(.tags(.`section 6`, .`section 6.1`), arguments: PKITS.keyUsageCases)
    func `The key usage cases of PKITS hold`(test: PKITS.Case) throws {
        switch try pkitsFailure(test) {
        case nil:
            #expect(test.isValid)

        case .keyCertSign:
            #expect(!test.isValid)

        case .some(let error):
            Issue.record("\(error)")
        }
    }

    @Test(.tags(.`section 6`, .`section 6.1`), arguments: PKITS.privateExtensionsCases)
    func `The private certificate extension cases of PKITS hold`(test: PKITS.Case) throws {
        switch try pkitsFailure(test) {
        case nil:
            #expect(test.isValid)

        case .criticalExtension:
            #expect(!test.isValid)

        case .some(let error):
            Issue.record("\(error)")
        }
    }

    @Test(.tags(.`section 6.1.5`, .`section 6.1.6`))
    func `Inherited DSA parameters reach the signature check and the result`() throws {
        let anchor = try #require(IETF.RFC.`5280`.TrustAnchor(try certificate(PKITS.bytes(of: "TrustAnchorRootCertificate"))))
        let authority = try certificate(PKITS.bytes(of: "DSACACert"))
        let inheriting = try certificate(PKITS.bytes(of: "DSAParametersInheritedCACert"))
        let entity = try certificate(PKITS.bytes(of: "ValidDSAParameterInheritanceTest5EE"))
        let parameters = authority.tbsCertificate.subjectPublicKeyInfo.algorithm.parameters
        #expect(inheriting.tbsCertificate.subjectPublicKeyInfo.algorithm.parameters == nil)

        var keys: [IETF.RFC.`5280`.SubjectPublicKeyInfo] = []
        let working = try IETF.RFC.`5280`.Path([authority, inheriting, entity])
            .validate(from: anchor, at: try time(2026, 1, 1)) { _, key in
                keys.append(key)
                return true
            }

        #expect(keys.last?.algorithm.parameters == parameters)
        #expect(keys.last?.subjectPublicKey == inheriting.tbsCertificate.subjectPublicKeyInfo.subjectPublicKey)
        #expect(working.subjectPublicKeyInfo.algorithm == authority.tbsCertificate.subjectPublicKeyInfo.algorithm)
        #expect(working.subjectPublicKeyInfo.subjectPublicKey == entity.tbsCertificate.subjectPublicKeyInfo.subjectPublicKey)
    }
}

extension `IETF.RFC.5280.Path Tests`.Test.Unit {
    @Test(.tags(.`section 6.1.5`, .`section 6.1.6`))
    func `The result is the key of the last certificate`() throws {
        let last = try leaf()
        let working = try IETF.RFC.`5280`.Path([last]).validate(from: try testAnchor(), at: try time(2027, 1, 1), verifying: accept)
        #expect(working.subjectPublicKeyInfo == last.tbsCertificate.subjectPublicKeyInfo)
    }

    @Test(.tags(.`section 6.1.4`), arguments: [IETF.RFC.`5280`.Certificate.Version.v1, .v2])
    func `An intermediate of version 1 or 2 is refused`(version: IETF.RFC.`5280`.Certificate.Version) throws {
        let anchor = try testAnchor()
        let authority = try name("authority")
        let old = try changed(Fixture.ca1) { tbs throws(ISO.`8824`.`1`.Error) in
            tbs.version = version
            tbs.issuer = anchor.name
            tbs.subject = authority
            tbs.extensions = []
        }
        let last = try changed(Fixture.leaf) { tbs throws(ISO.`8824`.`1`.Error) in tbs.issuer = authority }
        #expect(
            failure(of: IETF.RFC.`5280`.Path([old, last]), from: anchor, at: try time(2027, 1, 1))
                == .notCertificateAuthority(certificate: 0)
        )
    }

    @Test(.tags(.`section 4.2`), arguments: IETF.RFC.`5280`.Path.recognizedExtensions)
    func `A recognized critical extension that does not decode is refused`(extnID: ISO.`8824`.`1`.ObjectIdentifier) throws {
        let broken = IETF.RFC.`5280`.Extension(
            extnID: extnID,
            critical: true,
            extnValue: ISO.`8824`.`1`.OctetString(contentBytes: [0x01, 0x01, 0x00])
        )
        let found = failure(
            of: IETF.RFC.`5280`.Path([try leaf(extensions: [broken])]),
            from: try testAnchor(),
            at: try time(2027, 1, 1)
        )
        guard case .malformedExtension(certificate: 0, _) = found else {
            Issue.record("\(String(describing: found))")
            return
        }
    }

    @Test(.tags(.`section 4.2`))
    func `A duplicate extension is refused`() throws {
        let usage = try IETF.RFC.`5280`.ExtendedKeyUsage([IETF.RFC.`5280`.ExtendedKeyUsage.ID.serverAuth]).makeExtension()
        #expect(
            failure(of: IETF.RFC.`5280`.Path([try leaf(extensions: [usage, usage])]), from: try testAnchor(), at: try time(2027, 1, 1))
                == .duplicateExtension(certificate: 0, extnID: IETF.RFC.`5280`.Extension.ID.extendedKeyUsage)
        )
    }

    @Test(.tags(.`section 6`, .`section 6.1`))
    func `A certificate that appears twice is refused`() throws {
        let anchor = try testAnchor()
        let authority = try name("authority")
        let selfIssued = try issued(authority, by: authority, from: Fixture.ca1)
        let chain = IETF.RFC.`5280`.Path([
            try issued(authority, by: anchor.name, from: Fixture.ca1),
            selfIssued,
            selfIssued,
        ])
        #expect(failure(of: chain, from: anchor, at: try time(2027, 1, 1)) == .repeatedCertificate(certificate: 2))
    }

    @Test(arguments: ["用户@example.com", "用户@EXAMPLE.com"])
    func `An rfc822Name constraint holds for an SmtpUTF8Mailbox by its domain`(address: String) throws {
        let held = try mailbox(address)
        let host: IETF.RFC.`5280`.GeneralName = .rfc822Name("example.com")
        let other: IETF.RFC.`5280`.GeneralName = .rfc822Name("example.org")
        #expect(try failure(under: permitted(host), subject: try name("a"), alternatives: [held]) == nil)
        #expect(
            try failure(under: permitted(other), subject: try name("a"), alternatives: [held])
                == .nameNotPermitted(certificate: 1, name: held)
        )
        #expect(try failure(under: excluded(host), subject: try name("a"), alternatives: [held]) == .nameExcluded(certificate: 1, name: held))
        #expect(try failure(under: excluded(other), subject: try name("a"), alternatives: [held]) == nil)
        #expect(
            try failure(under: excluded(.rfc822Name(".com")), subject: try name("a"), alternatives: [held])
                == .nameExcluded(certificate: 1, name: held)
        )
    }

    @Test
    func `A constraint for one mailbox lets no SmtpUTF8Mailbox of its host through`() throws {
        let root: IETF.RFC.`5280`.GeneralName = .rfc822Name("root@example.com")
        let same = try mailbox("root@example.com")
        let elsewhere = try mailbox("root@example.org")
        #expect(
            try failure(under: permitted(root), subject: try name("a"), alternatives: [same])
                == .nameNotPermitted(certificate: 1, name: same)
        )
        #expect(try failure(under: excluded(root), subject: try name("a"), alternatives: [same]) == .nameExcluded(certificate: 1, name: same))
        #expect(
            try failure(under: excluded(root), subject: try name("a"), alternatives: [elsewhere])
                == .nameExcluded(certificate: 1, name: elsewhere)
        )
    }

    @Test(.tags(.`section 4.2.1.10`, .`section 6.1.3`))
    func `A constraint for one mailbox lets no mailbox through, and every name of another form`() throws {
        let root: IETF.RFC.`5280`.GeneralName = .rfc822Name("root@example.com")
        let host: IETF.RFC.`5280`.GeneralName = .dNSName("example.com")
        #expect(
            try failure(under: permitted(root), subject: try name("a"), alternatives: [root])
                == .nameNotPermitted(certificate: 1, name: root)
        )
        #expect(try failure(under: excluded(root), subject: try name("a"), alternatives: [root]) == .nameExcluded(certificate: 1, name: root))
        #expect(try failure(under: permitted(root), subject: try name("a"), alternatives: [host]) == nil)
    }

    @Test(arguments: ["example.com", "@example.com", "user@bücher.example"])
    func `An SmtpUTF8Mailbox without a readable domain is refused under an rfc822Name constraint`(address: String) throws {
        let held = try mailbox(address)
        let host: IETF.RFC.`5280`.GeneralName = .rfc822Name("example.com")
        #expect(
            try failure(under: permitted(host), subject: try name("a"), alternatives: [held])
                == .nameNotPermitted(certificate: 1, name: held)
        )
        #expect(try failure(under: excluded(host), subject: try name("a"), alternatives: [held]) == .nameExcluded(certificate: 1, name: held))
    }

    @Test(.tags(.`section 6.1.1`, .`section 6.1.2`))
    func `Initial name constraints hold for every certificate`() throws {
        let inside: IETF.RFC.`5280`.GeneralName = .dNSName("host.example.com")
        let outside: IETF.RFC.`5280`.GeneralName = .dNSName("host.example.org")
        let chain = IETF.RFC.`5280`.Path([
            try leaf(extensions: [try IETF.RFC.`5280`.SubjectAlternativeName([inside, outside]).makeExtension()])
        ])
        func refusal(within constraints: IETF.RFC.`5280`.NameConstraints) throws -> IETF.RFC.`5280`.Path.Error? {
            let anchor = try testAnchor()
            let now = try time(2027, 1, 1)
            do throws(IETF.RFC.`5280`.Path.Error) {
                try chain.validate(from: anchor, at: now, within: constraints, verifying: accept)
                return nil
            } catch {
                return error
            }
        }
        #expect(try refusal(within: permitted(.dNSName("example.com"))) == .nameNotPermitted(certificate: 0, name: outside))
        #expect(try refusal(within: excluded(.dNSName("example.org"))) == .nameExcluded(certificate: 0, name: outside))
        #expect(try refusal(within: excluded(.dNSName("example.net"))) == nil)
    }
}

extension `IETF.RFC.5280.Path Tests`.Test.Unit {
    @Test(.tags(.`section 6.2`))
    func `A trust anchor of a certificate carries the limits it states`() throws {
        let constraints = permitted(.dNSName("example.com"))
        let certificate = try changed(Fixture.root) { tbs throws(ISO.`8824`.`1`.Error) in
            tbs.extensions.append(try constraints.makeExtension())
        }
        let anchor = try #require(IETF.RFC.`5280`.TrustAnchor(certificate))
        #expect(anchor.validity == certificate.tbsCertificate.validity)
        #expect(anchor.nameConstraints == constraints)
        let bare = IETF.RFC.`5280`.TrustAnchor(subject: certificate)
        #expect(bare.validity == nil)
        #expect(bare.nameConstraints == nil)
        #expect(bare.pathLenConstraint == nil)
    }

    @Test
    func `A certificate that is not fit to issue gives no anchor`() throws {
        let unnamed = try changed(Fixture.root) { tbs throws(ISO.`8824`.`1`.Error) in tbs.subject = IETF.RFC.`5280`.Name([]) }
        let unconstrained = try changed(Fixture.root) { tbs throws(ISO.`8824`.`1`.Error) in
            tbs.extensions.removeAll { $0.extnID == IETF.RFC.`5280`.Extension.ID.basicConstraints }
        }
        let unsigning = try changed(Fixture.root) { tbs throws(ISO.`8824`.`1`.Error) in
            tbs.extensions.removeAll { $0.extnID == IETF.RFC.`5280`.Extension.ID.keyUsage }
            var usage = IETF.RFC.`5280`.KeyUsage()
            usage.cRLSign = true
            tbs.extensions.append(try usage.makeExtension())
        }
        let unknown = try changed(Fixture.root) { tbs throws(ISO.`8824`.`1`.Error) in
            tbs.extensions.append(
                try IETF.RFC.`5280`.Extension([1, 3, 6, 1, 4, 1, 99999, 1], criticality: .critical, encoding: IETF.RFC.`5280`.BasicConstraints(isCA: true))
            )
        }
        #expect(IETF.RFC.`5280`.TrustAnchor(unnamed) == nil)
        #expect(IETF.RFC.`5280`.TrustAnchor(unconstrained) == nil)
        #expect(IETF.RFC.`5280`.TrustAnchor(unsigning) == nil)
        #expect(IETF.RFC.`5280`.TrustAnchor(unknown) == nil)
    }

    @Test
    func `A trust anchor takes from its key usage whether it signs revocation lists`() throws {
        let silent = try changed(Fixture.root) { tbs throws(ISO.`8824`.`1`.Error) in
            tbs.extensions.removeAll { $0.extnID == IETF.RFC.`5280`.Extension.ID.keyUsage }
            var usage = IETF.RFC.`5280`.KeyUsage()
            usage.keyCertSign = true
            tbs.extensions.append(try usage.makeExtension())
        }
        #expect(try #require(IETF.RFC.`5280`.TrustAnchor(silent)).permitsRevocationListSigning == false)
        #expect(try testAnchor().permitsRevocationListSigning)
    }

    @Test(.tags(.`section 6.2`))
    func `A trust anchor outside its validity is refused`() throws {
        var anchor = try testAnchor()
        anchor.validity = IETF.RFC.`5280`.Validity(notBefore: try time(2026, 1, 1), notAfter: try time(2026, 2, 1))
        let chain = try path([Fixture.ca1, Fixture.ca0, Fixture.leaf])
        #expect(failure(of: chain, from: anchor, at: try time(2027, 1, 1)) == .anchorExpired)
        #expect(failure(of: chain, from: anchor, at: try time(2025, 1, 1)) == .anchorNotYetValid)
    }

    @Test(.tags(.`section 6.2`))
    func `The name constraints of a trust anchor hold for its chain`() throws {
        let authority = try name("authority")
        var anchor = try testAnchor()
        anchor.nameConstraints = permitted(.dNSName("example.com"))
        let outside: IETF.RFC.`5280`.GeneralName = .dNSName("host.example.org")
        let chain = IETF.RFC.`5280`.Path([
            try issued(authority, by: anchor.name, from: Fixture.ca1),
            try issued(try name("a"), by: authority, from: Fixture.leaf, alternatives: [outside]),
        ])
        #expect(failure(of: chain, from: anchor, at: try time(2027, 1, 1)) == .nameNotPermitted(certificate: 1, name: outside))
    }

    @Test(.tags(.`section 6.1.2`, .`section 6.2`))
    func `The path length of a trust anchor limits its chain`() throws {
        var anchor = try testAnchor()
        anchor.pathLenConstraint = 0
        let chain = try path([Fixture.ca1, Fixture.ca0, Fixture.leaf])
        #expect(failure(of: chain, from: anchor, at: try time(2027, 1, 1)) == .pathLength(certificate: 0))
    }

    @Test
    func `A certificate with too many names for the constraints above it is refused`() throws {
        let hosts = try (0..<1_025).map { IETF.RFC.`5280`.GeneralName.dNSName(try ISO.`8824`.`1`.IA5String("h\($0).example.com")) }
        let constraints = IETF.RFC.`5280`.NameConstraints(
            excludedSubtrees: hosts.map { _ in IETF.RFC.`5280`.GeneralSubtree(base: .dNSName("example.org")) }
        )
        #expect(try failure(under: constraints, subject: try name("a"), alternatives: hosts) == .nameComparisons(certificate: 1))
    }

    @Test(arguments: [(512, 512), (nil, 1_024), (1_024, nil), (512, 513), (1_025, nil)] as [(Int?, Int?)])
    func `A certificate may take 1048576 comparisons and not one more`(permitted: Int?, excluded: Int?) throws {
        let host: IETF.RFC.`5280`.GeneralName = .dNSName("a.example")
        let address = IETF.RFC.`5280`.GeneralSubtree(base: .iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: [10, 0, 0, 0, 255, 0, 0, 0])))
        let constraints = IETF.RFC.`5280`.NameConstraints(
            permittedSubtrees: permitted.map { Array(repeating: address, count: $0) },
            excludedSubtrees: excluded.map { Array(repeating: address, count: $0) }
        )
        let found = try failure(under: constraints, subject: try name("a"), alternatives: Array(repeating: host, count: 1_023))
        #expect(found == ((permitted ?? 0) + (excluded ?? 0) > 1_024 ? .nameComparisons(certificate: 1) : nil))
    }
}

extension `IETF.RFC.5280.Path Tests`.Test.Unit {
    @Test(.tags(.`section 4.2`))
    func `A noncritical extension that the path needs is refused when it cannot be read`() throws {
        let chain = IETF.RFC.`5280`.Path([
            try changed(Fixture.ca1) { tbs throws(ISO.`8824`.`1`.Error) in
                tbs.extensions = [
                    IETF.RFC.`5280`.Extension(
                        extnID: IETF.RFC.`5280`.Extension.ID.certificatePolicies,
                        critical: false,
                        extnValue: ISO.`8824`.`1`.OctetString(contentBytes: [0x05, 0x00])
                    )
                ]
            }
        ])
        let found = failure(of: chain, from: try testAnchor(), at: try time(2027, 1, 1))
        guard case .malformedExtension(certificate: 0, _) = found else {
            Issue.record("\(String(describing: found))")
            return
        }
    }

    @Test
    func `A certificate without a name breaks no name constraint`() throws {
        #expect(try failure(under: permitted(.dNSName("example.com")), subject: IETF.RFC.`5280`.Name([])) == nil)
    }
}

extension `IETF.RFC.5280.Path Tests`.Test.Unit {
    @Test(.tags(.`section 4.1.2.5`))
    func `The first and the last moment of a validity belong to it`() throws {
        let (first, last) = (try time(2026, 1, 1), try time(2027, 1, 1))
        var anchor = try testAnchor()
        anchor.validity = IETF.RFC.`5280`.Validity(notBefore: first, notAfter: last)
        let certificate = try changed(Fixture.leaf) { tbs throws(ISO.`8824`.`1`.Error) in
            tbs.issuer = anchor.name
            tbs.validity = IETF.RFC.`5280`.Validity(notBefore: first, notAfter: last)
        }
        for moment in [first, last] {
            #expect(failure(of: IETF.RFC.`5280`.Path([certificate]), from: anchor, at: moment) == nil)
        }
    }

    @Test(.tags(.`section 6.1.4`))
    func `A key whose parameters are NULL inherits those of its issuer`() throws {
        let algorithm: ISO.`8824`.`1`.ObjectIdentifier = [1, 2, 3]
        let stated = try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("parameters"))
        let empty = try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.Null())
        var anchor = try testAnchor()
        anchor.subjectPublicKeyInfo.algorithm = IETF.RFC.`5280`.AlgorithmIdentifier(algorithm: algorithm, parameters: stated)
        let certificate = try changed(Fixture.leaf) { tbs throws(ISO.`8824`.`1`.Error) in
            tbs.issuer = anchor.name
            tbs.subjectPublicKeyInfo.algorithm = IETF.RFC.`5280`.AlgorithmIdentifier(algorithm: algorithm, parameters: empty)
        }
        let output = try IETF.RFC.`5280`.Path([certificate]).validate(from: anchor, at: try time(2027, 1, 1), verifying: accept)
        #expect(output.subjectPublicKeyInfo.algorithm.parameters == stated)
    }

    @Test
    func `A trust anchor of version 1 has only its validity, and one without keyUsage signs all`() throws {
        let old = try changed(Fixture.root) { tbs throws(ISO.`8824`.`1`.Error) in
            tbs.version = .v1
            tbs.extensions = []
        }
        let anchor = try #require(IETF.RFC.`5280`.TrustAnchor(old))
        #expect(anchor.validity == old.tbsCertificate.validity)
        #expect(anchor.pathLenConstraint == nil)
        let silent = try changed(Fixture.root) { tbs throws(ISO.`8824`.`1`.Error) in
            tbs.extensions = [try IETF.RFC.`5280`.BasicConstraints(isCA: true, pathLenConstraint: 4).makeExtension()]
        }
        let full = try #require(IETF.RFC.`5280`.TrustAnchor(silent))
        #expect(full.permitsRevocationListSigning)
        #expect(full.pathLenConstraint == 4)
    }
}

private func failure(
    of certificates: [IETF.RFC.`5280`.Certificate],
    revocation: IETF.RFC.`5280`.Revocation.Status
) throws -> IETF.RFC.`5280`.Path.Error? {
    let anchor = try testAnchor()
    let now = try time(2027, 1, 1)
    do throws(IETF.RFC.`5280`.Path.Error) {
        try IETF.RFC.`5280`.Path(certificates).validate(from: anchor, at: now, revocation: { _, _ in revocation }, verifying: accept)
        return nil
    } catch {
        return error
    }
}

extension `IETF.RFC.5280.Path Tests`.Test.Unit {
    @Test(.tags(.`section 6.1.3`))
    func `Revocation is not checked for a certificate with noRevAvail or ocsp-nocheck`() throws {
        #expect(try failure(of: [leaf()], revocation: .undetermined) == .revocationUndetermined(certificate: 0))
        for found in [try Sample.noRevAvail(), try Sample.ocspNoCheck()] {
            #expect(try failure(of: [leaf(extensions: [found])], revocation: .undetermined) == nil, "\(found.extnID)")
        }
    }

    @Test(.tags(.`section 6.1.3`))
    func `noRevAvail in a CA certificate or beside a pointer to revocation information is refused`() throws {
        let noRevAvail = try Sample.noRevAvail()
        for pointer in try Sample.revocationPointers() {
            #expect(
                try failure(of: [leaf(extensions: [noRevAvail, pointer])], revocation: .unrevoked) == .noRevAvail(certificate: 0),
                "\(pointer.extnID)"
            )
        }
        #expect(
            try failure(of: [leaf(extensions: [noRevAvail, Sample.access(IETF.RFC.`5280`.AccessDescription.ID.caIssuers)])], revocation: .undetermined)
                == nil
        )
        let authority = try changed(Fixture.ca1) { tbs throws(ISO.`8824`.`1`.Error) in tbs.extensions.append(noRevAvail) }
        #expect(try failure(of: [authority], revocation: .unrevoked) == .noRevAvail(certificate: 0))
    }

    @Test(.tags(.`section 6.1.3`), arguments: [IETF.RFC.`5280`.Extension.ID.noRevAvail, IETF.RFC.`5280`.Extension.ID.ocspNoCheck])
    func `An extension that skips the revocation check and holds no NULL is refused`(extnID: ISO.`8824`.`1`.ObjectIdentifier) throws {
        let broken = IETF.RFC.`5280`.Extension(extnID: extnID, critical: false, extnValue: ISO.`8824`.`1`.OctetString(contentBytes: [0x01, 0x01, 0x00]))
        let found = try failure(of: [leaf(extensions: [broken])], revocation: .unrevoked)
        guard case .malformedExtension(certificate: 0, _) = found else {
            Issue.record("\(String(describing: found))")
            return
        }
    }

    @Test(.tags(.`section 6.1.3`))
    func `An unsigned certificate is refused, whatever the verifier says`() throws {
        let source = try leaf()
        let unsigned = try IETF.RFC.`5280`.Certificate(
            tbsCertificate: source.tbsCertificate,
            signatureAlgorithm: IETF.RFC.`5280`.AlgorithmIdentifier(algorithm: [1, 3, 6, 1, 5, 5, 7, 6, 36]),
            signatureValue: ISO.`8824`.`1`.BitString(bytes: [])
        )
        #expect(try failure(of: [unsigned], revocation: .unrevoked) == .signature(certificate: 0))
    }
}
