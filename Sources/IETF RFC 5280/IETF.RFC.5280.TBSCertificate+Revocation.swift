internal import ISO_8824_1
internal import ISO_8825_1

extension IETF.RFC.`5280`.TBSCertificate {
    func skipsRevocation() throws(ISO.`8824`.`1`.Error) -> Bool {
        let hasNoRevAvail = try self.states(IETF.RFC.`5280`.Extension.ID.noRevAvail)
        let hasNoCheck = try self.states(IETF.RFC.`5280`.Extension.ID.ocspNoCheck)
        return hasNoRevAvail || hasNoCheck
    }

    func permitsNoRevAvail() throws(ISO.`8824`.`1`.Error) -> Bool {
        typealias ID = IETF.RFC.`5280`.Extension.ID
        guard self.extensions.first(identified: ID.noRevAvail) != nil else { return true }
        guard self.extensions.first(identified: ID.cRLDistributionPoints) == nil, self.extensions.first(identified: ID.freshestCRL) == nil else { return false }
        if let found = self.extensions.first(identified: ID.basicConstraints), try IETF.RFC.`5280`.BasicConstraints(found).isCA { return false }
        guard let found = self.extensions.first(identified: ID.authorityInformationAccess) else { return true }
        return try IETF.RFC.`5280`.AuthorityInformationAccess(found).descriptions.allSatisfy { $0.accessMethod != IETF.RFC.`5280`.AccessDescription.ID.ocsp }
    }

    private func states(_ identifier: ISO.`8824`.`1`.ObjectIdentifier) throws(ISO.`8824`.`1`.Error) -> Bool {
        guard let found = self.extensions.first(identified: identifier) else { return false }
        _ = try ISO.`8824`.`1`.Null(derEncoded: found.extnValue.bytes)
        return true
    }
}
