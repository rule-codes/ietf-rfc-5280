# ietf-rfc-5280

Use this package when you read or write the DER structures of X.509 certificates and certificate revocation lists as profiled by RFC 5280, and need to know which parts of a value the profile allows.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-5280", branch: "main")`
- `.product(name: "IETF RFC 5280", package: "ietf-rfc-5280")`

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
- `IETF.RFC.5280.OtherName` (struct)
- `IETF.RFC.5280.Path` (struct)
- `IETF.RFC.5280.Path.Error` (enum)
- `IETF.RFC.5280.PolicyConstraints` (struct)
- `IETF.RFC.5280.PolicyInformation` (struct)
- `IETF.RFC.5280.PolicyInformation.ID` (enum)
- `IETF.RFC.5280.PolicyMappings` (struct)
- `IETF.RFC.5280.PolicyMappings.Mapping` (struct)
- `IETF.RFC.5280.PolicyQualifierInfo` (struct)
- `IETF.RFC.5280.PolicyQualifierInfo.ID` (enum)
- `IETF.RFC.5280.ReasonFlags` (struct)
- `IETF.RFC.5280.RelativeDistinguishedName` (struct)
- `IETF.RFC.5280.SubjectAlternativeName` (struct)
- `IETF.RFC.5280.SubjectDirectoryAttributes` (struct)
- `IETF.RFC.5280.SubjectKeyIdentifier` (struct)
- `IETF.RFC.5280.SubjectPublicKeyInfo` (struct)
- `IETF.RFC.5280.TBSCertList` (struct)
- `IETF.RFC.5280.TBSCertList.RevokedCertificate` (struct)
- `IETF.RFC.5280.TBSCertificate` (struct)
- `IETF.RFC.5280.Time` (enum)
- `IETF.RFC.5280.TrustAnchor` (struct)
- `IETF.RFC.5280.UserNotice` (struct)
- `IETF.RFC.5280.Validity` (struct)

## Notice

The certificates in `Tests/IETF RFC 5280 Tests/PKITS.swift` come from the Public Key Interoperability Test Suite (PKITS) of the National Institute of Standards and Technology, a work of the United States government that is not subject to copyright in the United States (17 U.S.C. 105).

What `Path.validate` and the purpose checks leave out, and why:

- A version 1 or version 2 intermediate certificate is refused, and no caller can vouch for one. RFC 5280 (6.1.4 (k)) allows refusing all of them.
- A name constraint for one single mailbox is no longer defined (RFC 9549). It still holds for an rfc822Name as RFC 5280 states it, and refuses every SmtpUTF8Mailbox at its host, permitted or excluded.
- The initial name constraints (`within`) cannot state an empty permitted set for a name form, because `NameConstraints` cannot.
- The extendedKeyUsage of a CA certificate does not restrict the certificates below it: RFC 5280 states no such rule.
- Revocation is not checked, so the PKITS cases that fail only on a CRL are not among the tests.
- Policy qualifiers are not returned, which RFC 9618 section 4.2 allows: `Path.Output` names the policies only. A critical certificatePolicies with a qualifier other than a CPS pointer or a user notice is refused.
- The valid_policy_tree is not returned. Policies are processed with the policy graph of RFC 9618, and section 5.6 deprecates the tree.
- The two signature algorithm fields of a certificate are not compared; `Certificate.hasConsistentSignatureAlgorithm` does that.

## Comparing names

`Name`, `RelativeDistinguishedName`, `AttributeTypeAndValue` and `GeneralName` have `matches(_:)`, and `Name.isWithin(_:)` asks whether a name is within a subtree. They compare as RFC 5280 section 7 says, with 7.2, 7.3 and 7.5 as RFC 9549 replaces them. `==` stays a comparison of the encoded values. Path validation, `Certificate.isSelfIssued` and the name constraints use these comparisons.

What they leave out, and why:

- The string preparation of RFC 4518. Its home is `ietf-rfc-4518`, which does not exist yet. A directory string is compared without case, without leading, trailing and repeated spaces and without regard to its string type, but a soft hyphen and a no-break space still tell two values apart, where RFC 4518 maps them to nothing and to a space.
- A TeletexString is compared by its bytes: its character set is not decoded.
- An internationalized host name that a URI writes percent-encoded is not converted to its A-labels, and of the LDAP scheme only the default port is normalized.
