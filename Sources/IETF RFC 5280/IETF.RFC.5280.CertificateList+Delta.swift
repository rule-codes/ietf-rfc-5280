internal import ISO_8824_1

extension IETF.RFC.`5280`.CertificateList {
    public var isDelta: Bool {
        self.tbsCertList.crlExtensions.first(identified: IETF.RFC.`5280`.Extension.ID.deltaCRLIndicator) != nil
    }

    public func isCombinable(withDelta delta: Self) -> Bool {
        guard !self.isDelta, self.tbsCertList.issuer.matches(delta.tbsCertList.issuer) else { return false }
        do throws(ISO.`8824`.`1`.Error) {
            guard try self.issuingDistributionPoint() == delta.issuingDistributionPoint(),
                try self.authorityKeyIdentifier() == delta.authorityKeyIdentifier(),
                let base = try delta.baseNumber(),
                let complete = try self.number(),
                let next = try delta.number()
            else { return false }
            return base <= complete && complete < next
        } catch {
            return false
        }
    }

    private func authorityKeyIdentifier() throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.AuthorityKeyIdentifier? {
        let found = self.tbsCertList.crlExtensions.first(identified: IETF.RFC.`5280`.Extension.ID.authorityKeyIdentifier)
        return try found.map { found throws(ISO.`8824`.`1`.Error) in
            try IETF.RFC.`5280`.AuthorityKeyIdentifier(found)
        }
    }

    private func number() throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.CRLNumber? {
        let found = self.tbsCertList.crlExtensions.first(identified: IETF.RFC.`5280`.Extension.ID.cRLNumber)
        return try found.map { found throws(ISO.`8824`.`1`.Error) in
            try IETF.RFC.`5280`.CRLNumber(found)
        }
    }

    private func baseNumber() throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.CRLNumber? {
        let found = self.tbsCertList.crlExtensions.first(identified: IETF.RFC.`5280`.Extension.ID.deltaCRLIndicator)
        return try found.map { found throws(ISO.`8824`.`1`.Error) in
            try IETF.RFC.`5280`.DeltaCRLIndicator(found).baseCRLNumber
        }
    }
}
