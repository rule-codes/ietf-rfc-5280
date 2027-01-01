import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.CRLDistributionPoints Tests` {}

extension `IETF.RFC.5280.CRLDistributionPoints Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.CRLDistributionPoints Tests`.Test.Unit {

    @Test(.tags(.`section 4.2.1.13`))
    func `A fullName URI distribution point encodes explicit-then-implicit`() throws {
        let points = IETF.RFC.`5280`.CRLDistributionPoints([
            IETF.RFC.`5280`.DistributionPoint(
                distributionPoint: .fullName([
                    .uniformResourceIdentifier(ISO.`8824`.`1`.IA5String("http://a.com/c"))
                ])
            )
        ])
        let fixture: [UInt8] = [
            0x30, 0x16,
            0x30, 0x14,
            0xa0, 0x12,
            0xa0, 0x10,
            0x86, 0x0e,
            0x68, 0x74, 0x74, 0x70, 0x3a, 0x2f, 0x2f, 0x61, 0x2e, 0x63, 0x6f, 0x6d, 0x2f, 0x63,
        ]
        #expect(try derBytes(of: points) == fixture)
        #expect(try IETF.RFC.`5280`.CRLDistributionPoints(derEncoded: fixture) == points)
    }

    @Test(.tags(.`section 4.2.1.13`))
    func `A nameRelativeToCRLIssuer distribution point round-trips`() throws {
        let rdn = IETF.RFC.`5280`.RelativeDistinguishedName([
            IETF.RFC.`5280`.AttributeTypeAndValue(
                type: ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.commonName,
                value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("CRL1"))
            )
        ])
        let points = IETF.RFC.`5280`.CRLDistributionPoints([
            IETF.RFC.`5280`.DistributionPoint(distributionPoint: .nameRelativeToCRLIssuer(rdn))
        ])
        #expect(try roundTrips(points))
    }

    @Test(.tags(.`section 4.2.1.13`))
    func `Reasons and cRLIssuer round-trip alongside the distribution point`() throws {
        var reasons = IETF.RFC.`5280`.ReasonFlags()
        reasons.keyCompromise = true
        reasons.cACompromise = true

        let points = IETF.RFC.`5280`.CRLDistributionPoints([
            IETF.RFC.`5280`.DistributionPoint(
                distributionPoint: .fullName([
                    .uniformResourceIdentifier(ISO.`8824`.`1`.IA5String("http://example.com/crl"))
                ]),
                reasons: reasons,
                cRLIssuer: [.dNSName(ISO.`8824`.`1`.IA5String("crl.example.com"))]
            )
        ])
        #expect(try roundTrips(points))

        let reparsed = try IETF.RFC.`5280`.CRLDistributionPoints(derEncoded: try derBytes(of: points))
        let reparsedReasons = try #require(reparsed.distributionPoints.first?.reasons)
        #expect(reparsedReasons.keyCompromise)
        #expect(reparsedReasons.cACompromise)
        #expect(!reparsedReasons.superseded)
    }

    @Test
    func `The extension bridge defaults to non-critical`() throws {
        let points = IETF.RFC.`5280`.CRLDistributionPoints([
            IETF.RFC.`5280`.DistributionPoint(
                distributionPoint: .fullName([
                    .uniformResourceIdentifier(ISO.`8824`.`1`.IA5String("http://example.com/crl"))
                ])
            )
        ])
        let certificateExtension = try points.makeExtension()
        #expect(!certificateExtension.critical)
        #expect(certificateExtension.extnID == [2, 5, 29, 31])
        #expect(try IETF.RFC.`5280`.CRLDistributionPoints(certificateExtension) == points)
    }

    @Test(.tags(.`section 4.2.1.15`))
    func `FreshestCRL shares the syntax under its own identifier`() throws {
        let freshest = IETF.RFC.`5280`.FreshestCRL([
            IETF.RFC.`5280`.DistributionPoint(
                distributionPoint: .fullName([
                    .uniformResourceIdentifier(ISO.`8824`.`1`.IA5String("http://example.com/delta"))
                ])
            )
        ])
        #expect(try roundTrips(freshest))
        let certificateExtension = try freshest.makeExtension()
        #expect(!certificateExtension.critical)
        #expect(certificateExtension.extnID == [2, 5, 29, 46])
        #expect(try IETF.RFC.`5280`.FreshestCRL(certificateExtension) == freshest)
    }
}

extension `IETF.RFC.5280.CRLDistributionPoints Tests`.Test.`Edge Case` {

    @Test
    func `An empty distribution point sequence is rejected`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.CRLDistributionPoints(derEncoded: [0x30, 0x00])
        }
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try derBytes(of: IETF.RFC.`5280`.CRLDistributionPoints([]))
        }
    }

    @Test(.tags(.`section 4.2.1.13`))
    func `A reasons-only distribution point is rejected`() {
        var reasons = IETF.RFC.`5280`.ReasonFlags()
        reasons.superseded = true
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try derBytes(of: IETF.RFC.`5280`.DistributionPoint(reasons: reasons))
        }
    }

    @Test
    func `ReasonFlags rejects bits beyond aACompromise`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.ReasonFlags(derEncoded: [0x03, 0x03, 0x00, 0x00, 0x40])
        }
    }

    @Test
    func `ReasonFlags refuses bits beyond aACompromise on serialize`() {
        for bit in (9...15) {
            #expect(throws: ISO.`8824`.`1`.Error.self, "bit \(bit)") {
                _ = try derBytes(of: IETF.RFC.`5280`.ReasonFlags(rawValue: 0x8000 >> UInt16(bit)))
            }
        }
    }

    @Test
    func `An empty ReasonFlags encodes as an empty bit string`() throws {
        let bytes = try derBytes(of: IETF.RFC.`5280`.ReasonFlags())
        #expect(bytes == [0x03, 0x01, 0x00])
    }

    @Test
    func `A distribution point name must carry a context tag`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.DistributionPoint.Name(derEncoded: [0x30, 0x00])
        }
    }

    @Test(.tags(.`section 4.2.1.13`))
    func `Profile deviations are preserved and reportable`() throws {
        let directoryName = IETF.RFC.`5280`.GeneralName.directoryName(
            IETF.RFC.`5280`.Name([
                IETF.RFC.`5280`.RelativeDistinguishedName([
                    IETF.RFC.`5280`.AttributeTypeAndValue(
                        type: ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.commonName,
                        value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("Issuer"))
                    )
                ])
            ])
        )
        let uri = IETF.RFC.`5280`.GeneralName.uniformResourceIdentifier(
            ISO.`8824`.`1`.IA5String("http://example.com/crl")
        )

        let conformant = IETF.RFC.`5280`.DistributionPoint(
            distributionPoint: .fullName([uri]),
            cRLIssuer: [directoryName]
        )
        #expect(conformant.isRFC5280Conformant)
        #expect(IETF.RFC.`5280`.CRLDistributionPoints([conformant]).isRFC5280Conformant)
        #expect(IETF.RFC.`5280`.FreshestCRL([conformant]).isRFC5280Conformant)

        let relative = IETF.RFC.`5280`.DistributionPoint(
            distributionPoint: .nameRelativeToCRLIssuer(
                IETF.RFC.`5280`.RelativeDistinguishedName([
                    IETF.RFC.`5280`.AttributeTypeAndValue(
                        type: ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.commonName,
                        value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("CRL1"))
                    )
                ])
            )
        )
        #expect(!relative.isRFC5280Conformant)
        #expect(!IETF.RFC.`5280`.CRLDistributionPoints([relative]).isRFC5280Conformant)
        #expect(try roundTrips(IETF.RFC.`5280`.CRLDistributionPoints([relative])))

        let badIssuer = IETF.RFC.`5280`.DistributionPoint(
            distributionPoint: .fullName([uri]),
            cRLIssuer: [uri]
        )
        #expect(!badIssuer.isRFC5280Conformant)
        #expect(try roundTrips(IETF.RFC.`5280`.CRLDistributionPoints([badIssuer])))
    }

    @Test
    func `An empty cRLIssuer is refused on parse and serialize and is not conformant`() {
        let empty = IETF.RFC.`5280`.DistributionPoint(cRLIssuer: [])
        #expect(!empty.isRFC5280Conformant)
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try derBytes(of: empty)
        }
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.DistributionPoint(derEncoded: [0x30, 0x02, 0xa2, 0x00])
        }
    }
}
