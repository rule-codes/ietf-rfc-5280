# ietf-rfc-5280

An independent implementation of IETF RFC 5280. Not affiliated with, endorsed by or certified by the IETF.

Use this package when you read or write the DER structures of X.509 certificates and certificate revocation lists as profiled by RFC 5280, and need to know which parts of a value the profile allows.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-5280", branch: "main")`
- `.product(name: "IETF RFC 5280", package: "ietf-rfc-5280")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 5280` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_5280

- `IETF.RFC.5280` (enum)
- `IETF.RFC.5280.AccessDescription` (struct)
- `IETF.RFC.5280.AccessDescription.ID` (enum)
- `IETF.RFC.5280.AlgorithmIdentifier` (struct)
- `IETF.RFC.5280.Attribute` (struct)
- `IETF.RFC.5280.AttributeTypeAndValue` (struct)
- `IETF.RFC.5280.AuthorityInformationAccess` (struct)
- `IETF.RFC.5280.AuthorityKeyIdentifier` (struct)
- `IETF.RFC.5280.BasicConstraints` (struct)
- `IETF.RFC.5280.CRLDistributionPoints` (struct)
- `IETF.RFC.5280.CRLNumber` (struct)
- `IETF.RFC.5280.CRLReason` (struct)
- `IETF.RFC.5280.Certificate` (struct)
- `IETF.RFC.5280.Certificate.SerialNumber` (struct)
- `IETF.RFC.5280.Certificate.Version` (struct)
- `IETF.RFC.5280.CertificateIssuer` (struct)
- `IETF.RFC.5280.CertificateList` (struct)
- `IETF.RFC.5280.CertificatePolicies` (struct)
- `IETF.RFC.5280.DeltaCRLIndicator` (struct)
- `IETF.RFC.5280.DirectoryString` (enum)
- `IETF.RFC.5280.DisplayText` (enum)
- `IETF.RFC.5280.DistributionPoint` (struct)
- `IETF.RFC.5280.DistributionPoint.Error` (enum)
- `IETF.RFC.5280.DistributionPoint.Name` (enum)
- `IETF.RFC.5280.EDIPartyName` (struct)
- `IETF.RFC.5280.ExtendedKeyUsage` (struct)
- `IETF.RFC.5280.ExtendedKeyUsage.ID` (enum)
- `IETF.RFC.5280.Extension` (struct)
- `IETF.RFC.5280.Extension.Criticality` (enum)
- `IETF.RFC.5280.Extension.ID` (enum)
- `IETF.RFC.5280.FreshestCRL` (struct)
- `IETF.RFC.5280.GeneralName` (enum)
- `IETF.RFC.5280.GeneralSubtree` (struct)
- `IETF.RFC.5280.HoldInstructionCode` (struct)
- `IETF.RFC.5280.HoldInstructionCode.ID` (enum)
- `IETF.RFC.5280.InhibitAnyPolicy` (struct)
- `IETF.RFC.5280.InvalidityDate` (struct)
- `IETF.RFC.5280.IssuerAlternativeName` (struct)
- `IETF.RFC.5280.IssuingDistributionPoint` (struct)
- `IETF.RFC.5280.KeyUsage` (struct)
- `IETF.RFC.5280.Name` (struct)
- `IETF.RFC.5280.NameConstraints` (struct)
- `IETF.RFC.5280.NameConstraints.DNSName` (enum)
- `IETF.RFC.5280.NameConstraints.IPAddress` (enum)
- `IETF.RFC.5280.NameConstraints.URI` (enum)
- `IETF.RFC.5280.NoticeReference` (struct)
- `IETF.RFC.5280.ORAddress` (struct)
- `IETF.RFC.5280.ORAddress.CountryName` (enum)
- `IETF.RFC.5280.ORAddress.DomainDefinedAttribute` (struct)
- `IETF.RFC.5280.ORAddress.ExtendedNetworkAddress` (enum)
- `IETF.RFC.5280.ORAddress.ExtensionAttribute` (enum)
- `IETF.RFC.5280.ORAddress.NumericOrPrintable` (enum)
- `IETF.RFC.5280.ORAddress.PDSParameter` (struct)
- `IETF.RFC.5280.ORAddress.PersonalName` (struct)
- `IETF.RFC.5280.ORAddress.PostalAttribute` (enum)
- `IETF.RFC.5280.ORAddress.PresentationAddress` (struct)
- `IETF.RFC.5280.ORAddress.StandardAttributes` (struct)
- `IETF.RFC.5280.ORAddress.TerminalType` (struct)
- `IETF.RFC.5280.ORAddress.UnformattedPostalAddress` (struct)
- `IETF.RFC.5280.OtherName` (struct)
- `IETF.RFC.5280.Path` (struct)
- `IETF.RFC.5280.Path.Error` (enum)
- `IETF.RFC.5280.Path.Output` (struct)
- `IETF.RFC.5280.Path.Policy` (struct)
- `IETF.RFC.5280.PolicyConstraints` (struct)
- `IETF.RFC.5280.PolicyInformation` (struct)
- `IETF.RFC.5280.PolicyInformation.ID` (enum)
- `IETF.RFC.5280.PolicyMappings` (struct)
- `IETF.RFC.5280.PolicyMappings.Mapping` (struct)
- `IETF.RFC.5280.PolicyQualifierInfo` (struct)
- `IETF.RFC.5280.PolicyQualifierInfo.ID` (enum)
- `IETF.RFC.5280.PrivateKeyUsagePeriod` (struct)
- `IETF.RFC.5280.ReasonFlags` (struct)
- `IETF.RFC.5280.RelativeDistinguishedName` (struct)
- `IETF.RFC.5280.Revocation` (struct)
- `IETF.RFC.5280.Revocation.Deltas` (enum)
- `IETF.RFC.5280.Revocation.Status` (enum)
- `IETF.RFC.5280.SubjectAlternativeName` (struct)
- `IETF.RFC.5280.SubjectDirectoryAttributes` (struct)
- `IETF.RFC.5280.SubjectInformationAccess` (struct)
- `IETF.RFC.5280.SubjectKeyIdentifier` (struct)
- `IETF.RFC.5280.SubjectKeyIdentifier.Method` (enum)
- `IETF.RFC.5280.SubjectPublicKeyInfo` (struct)
- `IETF.RFC.5280.TBSCertList` (struct)
- `IETF.RFC.5280.TBSCertList.RevokedCertificate` (struct)
- `IETF.RFC.5280.TBSCertificate` (struct)
- `IETF.RFC.5280.Time` (enum)
- `IETF.RFC.5280.TrustAnchor` (struct)
- `IETF.RFC.5280.UserNotice` (struct)
- `IETF.RFC.5280.Validity` (struct)

## Left out

- Section 1: advice that code cannot carry out. It introduces the document and says what changed since RFC 3280.
- Sections 2, 2.1, 2.2, 2.3 and 2.4: advice that code cannot carry out. They say for whom the profile is made and what it assumes, and ask nothing of a program.
- Sections 3, 3.1 and 3.2: advice that code cannot carry out. They describe the parts of a public key infrastructure and its history; what they name is defined in sections 4 to 6.
- Section 3.3: advice that code cannot carry out. It explains revocation; its one rule, how long an entry stays on a CRL, is a duty of the issuer that one list does not show.
- Sections 3.4 and 3.5: advice that code cannot carry out. They say that other documents define the protocols that carry and manage certificates, and define none.
- Section 4: advice that code cannot carry out. It says what the profile of certificates is for; the rules are in its subsections.
- Section 7: advice that code cannot carry out. It says why international names need care; the rules are in its subsections.
- Section 8: advice that code cannot carry out. It names risks and duties of authorities, administrators and users; its rule for a program, one trust anchor for a certificate and its CRL, is shown with section 6.3.3.
- Section 9: advice that code cannot carry out. It says that IANA has nothing to do.
- Appendix A: advice that code cannot carry out. It explains the notation of the two modules, which are sections A.1 and A.2.

## Notice

The certificates and CRLs in the `PKITS` files of `Tests/IETF RFC 5280 Tests` come from the Public Key Interoperability Test Suite (PKITS) of the National Institute of Standards and Technology, a work of the United States government that is not subject to copyright in the United States (17 U.S.C. 105).
