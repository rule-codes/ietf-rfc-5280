import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.AuthorityInformationAccess Tests` {}

extension `IETF.RFC.5280.AuthorityInformationAccess Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.AuthorityInformationAccess Tests`.Test.Unit {

    @Test(.tags(.`section 4.2.2.1`))
    func `Serializes an OCSP access description to the known DER bytes`() throws {
        let aia = IETF.RFC.`5280`.AuthorityInformationAccess([
            IETF.RFC.`5280`.AccessDescription(
                accessMethod: IETF.RFC.`5280`.AccessDescription.ID.ocsp,
                accessLocation: .uniformResourceIdentifier(ISO.`8824`.`1`.IA5String("http://ocsp.example.com"))
            )
        ])
        let fixture: [UInt8] = [
            0x30, 0x25,
            0x30, 0x23,
            0x06, 0x08, 0x2b, 0x06, 0x01, 0x05, 0x05, 0x07, 0x30, 0x01,
            0x86, 0x17,
            0x68, 0x74, 0x74, 0x70, 0x3a, 0x2f, 0x2f, 0x6f, 0x63, 0x73, 0x70,
            0x2e, 0x65, 0x78, 0x61, 0x6d, 0x70, 0x6c, 0x65, 0x2e, 0x63, 0x6f, 0x6d,
        ]
        #expect(try derBytes(of: aia) == fixture)
        #expect(try IETF.RFC.`5280`.AuthorityInformationAccess(derEncoded: fixture) == aia)
    }

    @Test
    func `An access description is read and written on its own`() throws {
        #expect(
            try roundTrips(
                IETF.RFC.`5280`.AccessDescription(
                    accessMethod: IETF.RFC.`5280`.AccessDescription.ID.ocsp,
                    accessLocation: .uniformResourceIdentifier(ISO.`8824`.`1`.IA5String("http://ocsp.example.com"))
                )
            )
        )
    }

    @Test(.tags(.`section 4.2.2`, .`section A.2`))
    func `Access methods carry the RFC 5280 assigned values`() {
        #expect(IETF.RFC.`5280`.AccessDescription.ID.ocsp.description == "1.3.6.1.5.5.7.48.1")
        #expect(IETF.RFC.`5280`.AccessDescription.ID.caIssuers.description == "1.3.6.1.5.5.7.48.2")
    }

    @Test(.tags(.`section 4.2.2`, .`section 4.2.2.1`))
    func `Round-trips OCSP and caIssuers together`() throws {
        let aia = IETF.RFC.`5280`.AuthorityInformationAccess([
            IETF.RFC.`5280`.AccessDescription(
                accessMethod: IETF.RFC.`5280`.AccessDescription.ID.ocsp,
                accessLocation: .uniformResourceIdentifier(ISO.`8824`.`1`.IA5String("http://ocsp.example.com"))
            ),
            IETF.RFC.`5280`.AccessDescription(
                accessMethod: IETF.RFC.`5280`.AccessDescription.ID.caIssuers,
                accessLocation: .uniformResourceIdentifier(ISO.`8824`.`1`.IA5String("http://ca.example.com/issuers"))
            ),
        ])
        #expect(try roundTrips(aia))
    }
}

extension `IETF.RFC.5280.AuthorityInformationAccess Tests`.Test.`Edge Case` {

    @Test(.tags(.`section 4.2.2.1`))
    func `An empty AIA is rejected at the wire boundary`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.AuthorityInformationAccess(derEncoded: [0x30, 0x00])
        }
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try derBytes(of: IETF.RFC.`5280`.AuthorityInformationAccess([]))
        }
    }

    @Test(.tags(.`section 4.2.2.1`))
    func `The extension bridge defaults to non-critical`() throws {
        let aia = IETF.RFC.`5280`.AuthorityInformationAccess([
            IETF.RFC.`5280`.AccessDescription(
                accessMethod: IETF.RFC.`5280`.AccessDescription.ID.ocsp,
                accessLocation: .uniformResourceIdentifier(ISO.`8824`.`1`.IA5String("http://ocsp.example.com"))
            )
        ])
        let certificateExtension = try aia.makeExtension()
        #expect(!certificateExtension.critical)
        #expect(certificateExtension.extnID == IETF.RFC.`5280`.Extension.ID.authorityInformationAccess)
        #expect(try IETF.RFC.`5280`.AuthorityInformationAccess(certificateExtension) == aia)
    }
}
