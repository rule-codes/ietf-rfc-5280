import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.CertificatePolicies Tests` {}

extension `IETF.RFC.5280.CertificatePolicies Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

private let examplePolicy: ISO.`8824`.`1`.ObjectIdentifier = [2, 16, 840, 1, 101, 3, 2, 1, 48, 1]
private let otherPolicy: ISO.`8824`.`1`.ObjectIdentifier = [2, 16, 840, 1, 101, 3, 2, 1, 48, 2]

extension `IETF.RFC.5280.CertificatePolicies Tests`.Test.Unit {

    @Test(.tags(.`section 4.2.1.4`))
    func `A bare policy OID round-trips`() throws {
        let policies = IETF.RFC.`5280`.CertificatePolicies([
            IETF.RFC.`5280`.PolicyInformation(policyIdentifier: examplePolicy)
        ])
        #expect(try roundTrips(policies))
    }

    @Test(.tags(.`section 4.2.1.4`))
    func `A CPS qualifier round-trips`() throws {
        let policies = IETF.RFC.`5280`.CertificatePolicies([
            IETF.RFC.`5280`.PolicyInformation(
                policyIdentifier: examplePolicy,
                policyQualifiers: [
                    IETF.RFC.`5280`.PolicyQualifierInfo(
                        policyQualifierID: IETF.RFC.`5280`.PolicyQualifierInfo.ID.cps,
                        qualifier: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.IA5String("https://example.com/cps"))
                    )
                ]
            )
        ])
        #expect(try roundTrips(policies))

        let qualifier = try #require(policies.policies.first?.policyQualifiers?.first)
        #expect(qualifier.isRFC5280Conformant)
        #expect(try qualifier.cpsURI() == (ISO.`8824`.`1`.IA5String("https://example.com/cps")))
    }

    @Test(.tags(.`section 4.2.1.4`))
    func `A user-notice qualifier round-trips`() throws {
        let notice = IETF.RFC.`5280`.UserNotice(explicitText: .utf8String(ISO.`8824`.`1`.UTF8String("Example notice")))
        let policies = IETF.RFC.`5280`.CertificatePolicies([
            IETF.RFC.`5280`.PolicyInformation(
                policyIdentifier: examplePolicy,
                policyQualifiers: [
                    IETF.RFC.`5280`.PolicyQualifierInfo(
                        policyQualifierID: IETF.RFC.`5280`.PolicyQualifierInfo.ID.unotice,
                        qualifier: try ISO.`8825`.`1`.`Any`(erasing: notice)
                    )
                ]
            )
        ])
        #expect(try roundTrips(policies))

        let qualifier = try #require(policies.policies.first?.policyQualifiers?.first)
        #expect(try qualifier.userNotice() == notice)
    }

    @Test(.tags(.`section 4.2.1.4`))
    func `anyPolicy is recognised`() {
        #expect(IETF.RFC.`5280`.PolicyInformation.ID.anyPolicy == [2, 5, 29, 32, 0])
        let policies = IETF.RFC.`5280`.CertificatePolicies([
            IETF.RFC.`5280`.PolicyInformation(policyIdentifier: IETF.RFC.`5280`.PolicyInformation.ID.anyPolicy)
        ])
        #expect(policies.assertsAnyPolicy)
        #expect(
            !IETF.RFC.`5280`.CertificatePolicies([
                IETF.RFC.`5280`.PolicyInformation(policyIdentifier: examplePolicy)
            ]).assertsAnyPolicy
        )
    }

    @Test
    func `The extension bridge defaults to non-critical`() throws {
        let policies = IETF.RFC.`5280`.CertificatePolicies([
            IETF.RFC.`5280`.PolicyInformation(policyIdentifier: examplePolicy)
        ])
        let certificateExtension = try policies.makeExtension()
        #expect(!certificateExtension.critical)
        #expect(certificateExtension.extnID == IETF.RFC.`5280`.Extension.ID.certificatePolicies)
        #expect(certificateExtension.extnID == [2, 5, 29, 32])
        #expect(try IETF.RFC.`5280`.CertificatePolicies(certificateExtension) == policies)
    }
}

extension `IETF.RFC.5280.CertificatePolicies Tests`.Test.`Edge Case` {

    @Test
    func `An empty policy sequence is rejected`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.CertificatePolicies(derEncoded: [0x30, 0x00])
        }
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try derBytes(of: IETF.RFC.`5280`.CertificatePolicies([]))
        }
    }

    @Test
    func `An empty qualifier sequence is rejected on serialize`() {
        let policies = IETF.RFC.`5280`.CertificatePolicies([
            IETF.RFC.`5280`.PolicyInformation(policyIdentifier: examplePolicy, policyQualifiers: [])
        ])
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try derBytes(of: policies)
        }
    }

    @Test(.tags(.`section 4.2.1.4`))
    func `Duplicate policy OIDs are reported`() {
        let duplicated = IETF.RFC.`5280`.CertificatePolicies([
            IETF.RFC.`5280`.PolicyInformation(policyIdentifier: examplePolicy),
            IETF.RFC.`5280`.PolicyInformation(policyIdentifier: examplePolicy),
        ])
        #expect(duplicated.hasDuplicatePolicies)

        let distinct = IETF.RFC.`5280`.CertificatePolicies([
            IETF.RFC.`5280`.PolicyInformation(policyIdentifier: examplePolicy),
            IETF.RFC.`5280`.PolicyInformation(policyIdentifier: otherPolicy),
        ])
        #expect(!distinct.hasDuplicatePolicies)
    }

    @Test(.tags(.`section 4.2.1.4`))
    func `The aggregate predicate folds duplicates and qualifier types`() throws {
        let conformant = IETF.RFC.`5280`.CertificatePolicies([
            IETF.RFC.`5280`.PolicyInformation(policyIdentifier: examplePolicy)
        ])
        #expect(conformant.isRFC5280Conformant)

        let duplicated = IETF.RFC.`5280`.CertificatePolicies([
            IETF.RFC.`5280`.PolicyInformation(policyIdentifier: examplePolicy),
            IETF.RFC.`5280`.PolicyInformation(policyIdentifier: examplePolicy),
        ])
        #expect(!duplicated.isRFC5280Conformant)

        let unknownQualifier = IETF.RFC.`5280`.CertificatePolicies([
            IETF.RFC.`5280`.PolicyInformation(
                policyIdentifier: examplePolicy,
                policyQualifiers: [
                    IETF.RFC.`5280`.PolicyQualifierInfo(
                        policyQualifierID: [1, 3, 6, 1, 4, 1, 99999, 7],
                        qualifier: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.UTF8String("opaque"))
                    )
                ]
            )
        ])
        #expect(!unknownQualifier.isRFC5280Conformant)
        #expect(!(try #require(unknownQualifier.policies.first).isRFC5280Conformant))
    }

    @Test
    func `An unknown qualifier type is preserved but flagged`() throws {
        let qualifier = IETF.RFC.`5280`.PolicyQualifierInfo(
            policyQualifierID: [1, 3, 6, 1, 4, 1, 99999, 7],
            qualifier: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.UTF8String("opaque"))
        )
        #expect(!qualifier.isRFC5280Conformant)
        let policies = IETF.RFC.`5280`.CertificatePolicies([
            IETF.RFC.`5280`.PolicyInformation(policyIdentifier: examplePolicy, policyQualifiers: [qualifier])
        ])
        #expect(try roundTrips(policies))
    }
}

extension `IETF.RFC.5280.CertificatePolicies Tests`.Test.Unit {
    @Test
    func `A user notice without a text conforms`() {
        #expect(IETF.RFC.`5280`.UserNotice().isRFC5280Conformant)
    }
}
