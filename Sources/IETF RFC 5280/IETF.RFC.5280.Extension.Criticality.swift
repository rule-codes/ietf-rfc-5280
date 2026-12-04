extension IETF.RFC.`5280`.Extension {
    /// Whether an extension is marked critical (§4.2): the choice the
    /// `critical BOOLEAN DEFAULT FALSE` field records.
    ///
    /// A certificate-using system MUST reject a certificate that holds a
    /// critical extension it does not recognize; a non-critical extension it
    /// does not recognize MAY be ignored.
    public enum Criticality: Hashable, Sendable {
        case critical
        case noncritical
    }
}
