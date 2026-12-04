internal import Cardinal
internal import ISO_8824

extension IETF.RFC.`5280` {
    /// The value of an `INTEGER (0..MAX)` field (`pathLenConstraint`,
    /// `BaseDistance`, `SkipCerts`) read from its DER INTEGER: a negative
    /// value is not one, and is rejected at the wire boundary.
    static func cardinal(_ value: Int, of field: String) throws(ISO.`8824`.Error) -> Cardinal {
        do {
            return try Cardinal(value)
        } catch {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "\(field) is INTEGER (0..MAX); got \(value)")
        }
    }

    /// The DER INTEGER of an `INTEGER (0..MAX)` field; a value beyond the
    /// encoder's integer range is rejected.
    static func integer(_ value: Cardinal, of field: String) throws(ISO.`8824`.Error) -> Int {
        do {
            return try Int(value)
        } catch {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "\(field) \(value) exceeds the encodable INTEGER range")
        }
    }
}
