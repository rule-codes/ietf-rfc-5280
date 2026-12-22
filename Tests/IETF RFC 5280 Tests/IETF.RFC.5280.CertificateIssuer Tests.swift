import ISO_8824
import ISO_8825
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.CertificateIssuer Tests` {
    @Test
    func `The extension is critical and gives the names back`() throws {
        let issuer = IETF.RFC.`5280`.CertificateIssuer([.dNSName(ISO.`8824`.IA5String("ca.example.com"))])
        let certificateExtension = try issuer.makeExtension()
        #expect(certificateExtension.critical)
        #expect(certificateExtension.extnID == [2, 5, 29, 29])
        #expect(try IETF.RFC.`5280`.CertificateIssuer(certificateExtension) == issuer)
    }
}
