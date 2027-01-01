import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.CertificateIssuer Tests` {
    @Test(.tags(.`section 5.3.3`))
    func `The extension is critical and gives the names back`() throws {
        let issuer = IETF.RFC.`5280`.CertificateIssuer([.dNSName(ISO.`8824`.`1`.IA5String("ca.example.com"))])
        let certificateExtension = try issuer.makeExtension()
        #expect(certificateExtension.critical)
        #expect(certificateExtension.extnID == [2, 5, 29, 29])
        #expect(try IETF.RFC.`5280`.CertificateIssuer(certificateExtension) == issuer)
    }
}
