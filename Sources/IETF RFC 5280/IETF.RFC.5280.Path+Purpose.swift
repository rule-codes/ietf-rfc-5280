public import ISO_8824_1

extension IETF.RFC.`5280`.Path {
    public func permits(_ purpose: ISO.`8824`.`1`.ObjectIdentifier) throws(ISO.`8824`.`1`.Error) -> Bool {
        guard let endEntity = self.certificates.last else { return false }
        for authority in self.certificates.dropLast() {
            guard try authority.keyPurposesAllow(purpose) else { return false }
        }
        return try endEntity.permits(purpose)
    }
}
