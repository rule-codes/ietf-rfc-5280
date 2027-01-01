import Cardinal
import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.PolicyMappings Tests` {}

extension `IETF.RFC.5280.PolicyMappings Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

private let issuerPolicy: ISO.`8824`.`1`.ObjectIdentifier = [2, 16, 840, 1, 101, 3, 2, 1, 48, 1]
private let subjectPolicy: ISO.`8824`.`1`.ObjectIdentifier = [2, 16, 840, 1, 101, 3, 2, 1, 48, 2]

extension `IETF.RFC.5280.PolicyMappings Tests`.Test.Unit {

    @Test(.tags(.`section 4.2.1.5`))
    func `A mapping pair round-trips`() throws {
        let mappings = IETF.RFC.`5280`.PolicyMappings([
            IETF.RFC.`5280`.PolicyMappings.Mapping(
                issuerDomainPolicy: issuerPolicy,
                subjectDomainPolicy: subjectPolicy
            )
        ])
        #expect(try roundTrips(mappings))
    }

    @Test
    func `A mapping is read and written on its own`() throws {
        #expect(
            try roundTrips(
                IETF.RFC.`5280`.PolicyMappings.Mapping(issuerDomainPolicy: issuerPolicy, subjectDomainPolicy: subjectPolicy)
            )
        )
    }

    @Test(.tags(.`section 4.2.1.5`))
    func `The extension bridge defaults to critical`() throws {
        let mappings = IETF.RFC.`5280`.PolicyMappings([
            IETF.RFC.`5280`.PolicyMappings.Mapping(
                issuerDomainPolicy: issuerPolicy,
                subjectDomainPolicy: subjectPolicy
            )
        ])
        let certificateExtension = try mappings.makeExtension()
        #expect(certificateExtension.critical)
        #expect(certificateExtension.extnID == [2, 5, 29, 33])
        #expect(try IETF.RFC.`5280`.PolicyMappings(certificateExtension) == mappings)
    }

    @Test(.tags(.`section 4.2.1.14`))
    func `InhibitAnyPolicy encodes as a bare integer`() throws {
        let inhibit = IETF.RFC.`5280`.InhibitAnyPolicy(skipCerts: 1)
        #expect(try derBytes(of: inhibit) == [0x02, 0x01, 0x01])
        #expect(try IETF.RFC.`5280`.InhibitAnyPolicy(derEncoded: [0x02, 0x01, 0x01]) == inhibit)

        let certificateExtension = try inhibit.makeExtension()
        #expect(certificateExtension.critical)
        #expect(certificateExtension.extnID == [2, 5, 29, 54])
        #expect(try IETF.RFC.`5280`.InhibitAnyPolicy(certificateExtension) == inhibit)
    }
}

extension `IETF.RFC.5280.PolicyMappings Tests`.Test.`Edge Case` {

    @Test(.tags(.`section 4.2.1.5`))
    func `An empty mapping sequence is rejected`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.PolicyMappings(derEncoded: [0x30, 0x00])
        }
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try derBytes(of: IETF.RFC.`5280`.PolicyMappings([]))
        }
    }

    @Test(.tags(.`section 4.2.1.5`))
    func `Mapping to or from anyPolicy is reported non-conformant`() throws {
        let anyPolicy = IETF.RFC.`5280`.PolicyInformation.ID.anyPolicy
        let fromAny = IETF.RFC.`5280`.PolicyMappings.Mapping(
            issuerDomainPolicy: anyPolicy,
            subjectDomainPolicy: subjectPolicy
        )
        let toAny = IETF.RFC.`5280`.PolicyMappings.Mapping(
            issuerDomainPolicy: issuerPolicy,
            subjectDomainPolicy: anyPolicy
        )
        #expect(!fromAny.isRFC5280Conformant)
        #expect(!toAny.isRFC5280Conformant)
        #expect(!IETF.RFC.`5280`.PolicyMappings([fromAny]).isRFC5280Conformant)

        let conformant = IETF.RFC.`5280`.PolicyMappings.Mapping(
            issuerDomainPolicy: issuerPolicy,
            subjectDomainPolicy: subjectPolicy
        )
        #expect(conformant.isRFC5280Conformant)
        #expect(IETF.RFC.`5280`.PolicyMappings([conformant]).isRFC5280Conformant)

        #expect(try roundTrips(IETF.RFC.`5280`.PolicyMappings([fromAny])))
    }

    @Test(.tags(.`section 4.2.1.14`))
    func `A negative InhibitAnyPolicy is rejected`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.InhibitAnyPolicy(derEncoded: [0x02, 0x01, 0xFF])
        }
    }
}
