import IETF_RFC_5280
import ISO_8824_1
import Testing

private let list = "ldap://ldap.example.com/cn=example%20CA,dc=example,dc=com?certificateRevocationList;binary"
private let authorities = "ldap:///cn=CA,dc=example,dc=com?cACertificate;binary,crossCertificatePair;binary"

@Suite
struct `IETF.RFC.5280.GeneralName+Location Tests` {
    @Test(
        .tags(.`section 4.2.1.13`, .`section 5.2.5`),
        arguments: [
            (list, true), ("ldap:///cn=CA,dc=example,dc=com?authorityRevocationList;binary", true), ("http://example.com/crl", true),
            (authorities, false), ("ldap://ldap.example.com/cn=CA", false), ("ldap://ldap.example.com/?certificateRevocationList", false),
            ("ldap://ldap.example.com/cn=CA??base", false), ("crl", false), ("http://[", false),
        ]
    )
    func `A distribution point in LDAP names an entry and one attribute`(uri: String, conforms: Bool) throws {
        let name = IETF.RFC.`5280`.DistributionPoint.Name.fullName([try Sample.uri(uri)])
        let point = IETF.RFC.`5280`.DistributionPoint(distributionPoint: name)
        #expect(point.isRFC5280Conformant == conforms)
        #expect(IETF.RFC.`5280`.IssuingDistributionPoint(distributionPoint: name).isRFC5280Conformant == conforms)
        #expect(try Sample.certificate([Sample.authorityKey(), IETF.RFC.`5280`.FreshestCRL([point]).makeExtension()]).isRFC5280Conformant == conforms)
    }

    @Test(
        .tags(.`section 4.2.2.1`, .`section 4.2.2.2`, .`section 5.2.7`),
        arguments: [
            (authorities, true), (list, true), ("http://example.com/ca.p7c", true),
            ("ldap://ldap.example.com/cn=CA", false), ("ldap://ldap.example.com/?cACertificate", false), ("ca.cer", false),
        ]
    )
    func `An access location in LDAP names an entry and its attributes`(uri: String, conforms: Bool) throws {
        let issuers = IETF.RFC.`5280`.AccessDescription(
            accessMethod: IETF.RFC.`5280`.AccessDescription.ID.caIssuers,
            accessLocation: try Sample.uri(uri)
        )
        let repository = IETF.RFC.`5280`.AccessDescription(
            accessMethod: IETF.RFC.`5280`.AccessDescription.ID.caRepository,
            accessLocation: try Sample.uri(uri)
        )
        #expect(issuers.isRFC5280Conformant == conforms)
        for access in [
            try IETF.RFC.`5280`.AuthorityInformationAccess([issuers]).makeExtension(),
            try IETF.RFC.`5280`.SubjectInformationAccess([repository]).makeExtension(),
        ] {
            #expect(try Sample.certificate([Sample.authorityKey(), access]).isRFC5280Conformant == conforms)
        }
    }

    @Test
    func `A location of another form has no syntax of its own`() throws {
        let directory = IETF.RFC.`5280`.GeneralName.directoryName(try Sample.name("Issuer"))
        #expect(IETF.RFC.`5280`.DistributionPoint(distributionPoint: .fullName([directory])).isRFC5280Conformant)
        #expect(IETF.RFC.`5280`.AccessDescription(accessMethod: [1, 2, 3], accessLocation: directory).isRFC5280Conformant)
    }

    @Test(.tags(.`section 4.2.1.13`))
    func `A CRL issuer has a name`() throws {
        #expect(IETF.RFC.`5280`.DistributionPoint(cRLIssuer: [.directoryName(try Sample.name("Issuer"))]).isRFC5280Conformant)
        #expect(!IETF.RFC.`5280`.DistributionPoint(cRLIssuer: [.directoryName(IETF.RFC.`5280`.Name([]))]).isRFC5280Conformant)
    }
}
