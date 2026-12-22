import ISO_8824
import ISO_8825
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.IssuingDistributionPoint Tests` {
    @Test
    func `The extension is critical and gives the distribution point back`() throws {
        let point = IETF.RFC.`5280`.IssuingDistributionPoint(
            distributionPoint: .fullName([.uniformResourceIdentifier(ISO.`8824`.IA5String("http://example.com/crl"))])
        )
        let certificateExtension = try point.makeExtension()
        #expect(certificateExtension.critical)
        #expect(certificateExtension.extnID == [2, 5, 29, 28])
        #expect(try IETF.RFC.`5280`.IssuingDistributionPoint(certificateExtension) == point)
    }
}
