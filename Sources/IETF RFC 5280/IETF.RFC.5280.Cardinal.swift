internal import Cardinal
internal import ISO_8824

extension IETF.RFC.`5280` {
    static func cardinal(_ value: Int, of field: String) throws(ISO.`8824`.Error) -> Cardinal {
        do {
            return try Cardinal(value)
        } catch {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "\(field) is INTEGER (0..MAX); got \(value)")
        }
    }

    static func integer(_ value: Cardinal, of field: String) throws(ISO.`8824`.Error) -> Int {
        do {
            return try Int(value)
        } catch {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "\(field) \(value) exceeds the encodable INTEGER range")
        }
    }
}
