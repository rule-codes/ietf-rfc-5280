import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.IssuingDistributionPoint Tests` {
    @Test(.tags(.`section 5.2.5`))
    func `The extension is critical and gives the distribution point back`() throws {
        let point = IETF.RFC.`5280`.IssuingDistributionPoint(
            distributionPoint: .fullName([.uniformResourceIdentifier(ISO.`8824`.`1`.IA5String("http://example.com/crl"))])
        )
        let certificateExtension = try point.makeExtension()
        #expect(certificateExtension.critical)
        #expect(certificateExtension.extnID == [2, 5, 29, 28])
        #expect(try IETF.RFC.`5280`.IssuingDistributionPoint(certificateExtension) == point)
    }
}

extension `IETF.RFC.5280.IssuingDistributionPoint Tests` {
    @Test(.tags(.`section 5.2.5`))
    func `An issuing distribution point is not empty and not for attribute certificates`() {
        #expect(!IETF.RFC.`5280`.IssuingDistributionPoint().isRFC5280Conformant)
        #expect(!IETF.RFC.`5280`.IssuingDistributionPoint(onlyContainsAttributeCerts: true).isRFC5280Conformant)
        #expect(IETF.RFC.`5280`.IssuingDistributionPoint(indirectCRL: true).isRFC5280Conformant)
    }
}
