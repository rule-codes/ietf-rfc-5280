public import Cardinal
import Product_Macro

extension IETF.RFC.`5280` {
    @Memberwise
    @frozen public struct TrustAnchor: Hashable {
        public var name: IETF.RFC.`5280`.Name

        public var subjectPublicKeyInfo: IETF.RFC.`5280`.SubjectPublicKeyInfo

        public var validity: IETF.RFC.`5280`.Validity?

        public var nameConstraints: IETF.RFC.`5280`.NameConstraints?

        public var pathLenConstraint: Cardinal?

        public var permitsRevocationListSigning: Bool = true

    }
}

extension IETF.RFC.`5280`.TrustAnchor {
    public init(subject certificate: IETF.RFC.`5280`.Certificate) {
        self.init(
            name: certificate.tbsCertificate.subject,
            subjectPublicKeyInfo: certificate.tbsCertificate.subjectPublicKeyInfo
        )
    }

    public init?(_ certificate: IETF.RFC.`5280`.Certificate) {
        let tbs = certificate.tbsCertificate
        guard !tbs.subject.isEmpty else { return nil }
        self.init(subject: certificate)
        self.validity = tbs.validity
        guard tbs.version >= .v3 else { return }
        do throws(IETF.RFC.`5280`.Path.Error) {
            try IETF.RFC.`5280`.Path.checkExtensions(of: tbs, at: .zero)
            let basic = try IETF.RFC.`5280`.Path.extensionValue(
                of: tbs,
                at: .zero,
                identified: IETF.RFC.`5280`.BasicConstraints.extensionID,
                as: IETF.RFC.`5280`.BasicConstraints.init
            )
            guard let basic, basic.isCA else { return nil }
            let usage = try IETF.RFC.`5280`.Path.extensionValue(
                of: tbs,
                at: .zero,
                identified: IETF.RFC.`5280`.KeyUsage.extensionID,
                as: IETF.RFC.`5280`.KeyUsage.init
            )
            guard usage?.keyCertSign ?? true else { return nil }
            self.permitsRevocationListSigning = usage?.cRLSign ?? true
            self.pathLenConstraint = basic.pathLenConstraint
            self.nameConstraints = try IETF.RFC.`5280`.Path.extensionValue(
                of: tbs,
                at: .zero,
                identified: IETF.RFC.`5280`.NameConstraints.extensionID,
                as: IETF.RFC.`5280`.NameConstraints.init
            )
        } catch {
            return nil
        }
    }
}
