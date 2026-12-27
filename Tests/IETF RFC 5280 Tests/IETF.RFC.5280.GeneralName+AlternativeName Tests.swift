import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.GeneralName+AlternativeName Tests` {
    @Test
    func `Alternative names are not empty`() throws {
        #expect(IETF.RFC.`5280`.SubjectAlternativeName([try Sample.dns("example.com")]).isRFC5280Conformant)
        for empty in [
            try Sample.dns(""), try Sample.dns(" "), try Sample.uri("relative/path"),
            .iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: [1, 2, 3])),
            .directoryName(IETF.RFC.`5280`.Name([])),
        ] {
            let names = IETF.RFC.`5280`.SubjectAlternativeName([empty])
            #expect(!names.isRFC5280Conformant, "\(empty)")
            #expect(!IETF.RFC.`5280`.IssuerAlternativeName([empty]).isRFC5280Conformant)
            #expect(try !Sample.certificate([Sample.authorityKey(), names.makeExtension()]).isRFC5280Conformant)
        }
    }
}

extension `IETF.RFC.5280.GeneralName+AlternativeName Tests` {
    @Test
    func `A URI that cannot be read is no alternative name and a form without a rule is one`() throws {
        #expect(!IETF.RFC.`5280`.SubjectAlternativeName([.uniformResourceIdentifier("http://[")]).isRFC5280Conformant)
        #expect(IETF.RFC.`5280`.SubjectAlternativeName([.registeredID([1, 2, 3])]).isRFC5280Conformant)
        #expect(IETF.RFC.`5280`.SubjectAlternativeName([.directoryName(try Sample.name("a"))]).isRFC5280Conformant)
    }
}
