public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct TBSCertList: Hashable {
        public var version: IETF.RFC.`5280`.Certificate.Version?

        public var signature: IETF.RFC.`5280`.AlgorithmIdentifier

        public var issuer: IETF.RFC.`5280`.Name

        public var thisUpdate: IETF.RFC.`5280`.Time

        public var nextUpdate: IETF.RFC.`5280`.Time?

        public var revokedCertificates: [IETF.RFC.`5280`.TBSCertList.RevokedCertificate]

        public var crlExtensions: [IETF.RFC.`5280`.Extension]

        public init(
            version: IETF.RFC.`5280`.Certificate.Version? = nil,
            signature: IETF.RFC.`5280`.AlgorithmIdentifier,
            issuer: IETF.RFC.`5280`.Name,
            thisUpdate: IETF.RFC.`5280`.Time,
            nextUpdate: IETF.RFC.`5280`.Time? = nil,
            revokedCertificates: [IETF.RFC.`5280`.TBSCertList.RevokedCertificate] = [],
            crlExtensions: [IETF.RFC.`5280`.Extension] = []
        ) {
            self.version = version
            self.signature = signature
            self.issuer = issuer
            self.thisUpdate = thisUpdate
            self.nextUpdate = nextUpdate
            self.revokedCertificates = revokedCertificates
            self.crlExtensions = crlExtensions
        }
    }
}

extension IETF.RFC.`5280`.TBSCertList {
    public var minimumRequiredVersion: IETF.RFC.`5280`.Certificate.Version? {
        if !self.crlExtensions.isEmpty {
            return .v2
        }
        if self.revokedCertificates.contains(where: { !$0.crlEntryExtensions.isEmpty }) {
            return .v2
        }
        return nil
    }
}

extension IETF.RFC.`5280`.TBSCertList: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self = try ISO.`8825`.`1`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let rawVersion: Int? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tag: .integer)
            let signature = try IETF.RFC.`5280`.AlgorithmIdentifier(derEncoded: &nodes)
            let issuer = try IETF.RFC.`5280`.Name(derEncoded: &nodes)
            let thisUpdate = try IETF.RFC.`5280`.Time(derEncoded: &nodes)

            var nextUpdate: IETF.RFC.`5280`.Time?
            var revokedCertificates: [IETF.RFC.`5280`.TBSCertList.RevokedCertificate] = []
            var crlExtensions: [IETF.RFC.`5280`.Extension] = []

            var child = nodes.next()
            if let time = child,
                time.identifier == ISO.`8824`.`1`.UTCTime.defaultIdentifier
                    || time.identifier == ISO.`8824`.`1`.GeneralizedTime.defaultIdentifier
            {
                nextUpdate = try IETF.RFC.`5280`.Time(derEncoded: time)
                child = nodes.next()
            }
            if let list = child, list.identifier == ISO.`8824`.`1`.Identifier.sequence {
                revokedCertificates = try ISO.`8825`.`1`.DER.sequence(
                    of: IETF.RFC.`5280`.TBSCertList.RevokedCertificate.self,
                    identifier: .sequence,
                    rootNode: list
                )
                child = nodes.next()
            }
            if let tagged = child, tagged.identifier == ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific) {
                guard case .constructed(let children) = tagged.content else {
                    throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "crlExtensions explicit tag must be constructed")
                }
                var wrapped = children.makeIterator()
                guard let extensionsNode = wrapped.next(), wrapped.next() == nil else {
                    throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "crlExtensions explicit tag must wrap exactly one Extensions")
                }
                crlExtensions = try ISO.`8825`.`1`.DER.sequence(
                    of: IETF.RFC.`5280`.Extension.self,
                    identifier: .sequence,
                    rootNode: extensionsNode
                )
                guard !crlExtensions.isEmpty else {
                    throw ISO.`8824`.`1`.Error.invalidASN1Object(
                        reason: "Extensions is SEQUENCE SIZE (1..MAX); an empty list must be encoded as an absent field"
                    )
                }
                child = nodes.next()
            }
            if let unexpected = child {
                throw ISO.`8824`.`1`.Error.unexpectedFieldType(unexpected.identifier)
            }

            return Self(
                version: rawVersion.map { IETF.RFC.`5280`.Certificate.Version(rawValue: $0) },
                signature: signature,
                issuer: issuer,
                thisUpdate: thisUpdate,
                nextUpdate: nextUpdate,
                revokedCertificates: revokedCertificates,
                crlExtensions: crlExtensions
            )
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            if let version = self.version {
                try coder.serialize(version)
            }
            try coder.serialize(self.signature)
            try coder.serialize(self.issuer)
            try coder.serialize(self.thisUpdate)
            if let nextUpdate = self.nextUpdate {
                try coder.serialize(nextUpdate)
            }
            if !self.revokedCertificates.isEmpty {
                try coder.appendConstructedNode(identifier: .sequence) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
                    for revoked in self.revokedCertificates {
                        try coder.serialize(revoked)
                    }
                }
            }
            if !self.crlExtensions.isEmpty {
                try coder.serialize(explicitlyTaggedWithTagNumber: 0, tagClass: .contextSpecific) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
                    try coder.appendConstructedNode(identifier: .sequence) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
                        for crlExtension in self.crlExtensions {
                            try coder.serialize(crlExtension)
                        }
                    }
                }
            }
        }
    }
}
