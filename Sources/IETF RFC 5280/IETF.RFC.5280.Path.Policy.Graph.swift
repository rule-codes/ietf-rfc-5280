internal import ISO_8824_1

extension IETF.RFC.`5280`.Path.Policy {
    struct Graph {
        private var levels: [[ISO.`8824`.`1`.ObjectIdentifier: Node]]

        init() {
            let anyPolicy = IETF.RFC.`5280`.PolicyInformation.ID.anyPolicy
            self.levels = [[anyPolicy: Node(parents: [], expected: [anyPolicy])]]
        }
    }
}

extension IETF.RFC.`5280`.Path.Policy.Graph {
    var isEmpty: Bool {
        self.levels.last?.isEmpty ?? true
    }

    mutating func append(asserting policies: [ISO.`8824`.`1`.ObjectIdentifier], admitsAnyPolicy: Bool) {
        let anyPolicy = IETF.RFC.`5280`.PolicyInformation.ID.anyPolicy
        let above = self.levels.last ?? [:]
        var expecting: [ISO.`8824`.`1`.ObjectIdentifier: [ISO.`8824`.`1`.ObjectIdentifier]] = [:]
        for (policy, node) in above {
            for expected in node.expected {
                expecting[expected, default: []].append(policy)
            }
        }
        var level: [ISO.`8824`.`1`.ObjectIdentifier: Node] = [:]
        for policy in policies where policy != anyPolicy {
            if let parents = expecting[policy] {
                level[policy] = Node(parents: parents, expected: [policy])
            } else if above[anyPolicy] != nil {
                level[policy] = Node(parents: [anyPolicy], expected: [policy])
            }
        }
        if admitsAnyPolicy, policies.contains(anyPolicy) {
            for (policy, parents) in expecting where level[policy] == nil {
                level[policy] = Node(parents: parents, expected: [policy])
            }
        }
        self.levels.append(level)
    }

    mutating func map(
        _ mappings: [ISO.`8824`.`1`.ObjectIdentifier: Swift.Set<ISO.`8824`.`1`.ObjectIdentifier>],
        permitted: Bool
    ) {
        let anyPolicy = IETF.RFC.`5280`.PolicyInformation.ID.anyPolicy
        guard let depth = self.levels.indices.last else { return }
        for (issuer, subjects) in mappings {
            if !permitted {
                self.levels[depth][issuer] = nil
            } else if self.levels[depth][issuer] != nil {
                self.levels[depth][issuer]?.expected = subjects
            } else if self.levels[depth][anyPolicy] != nil {
                self.levels[depth][issuer] = Node(parents: [anyPolicy], expected: subjects)
            }
        }
    }

    var authorityConstrainedPolicies: Swift.Set<ISO.`8824`.`1`.ObjectIdentifier> {
        let anyPolicy = IETF.RFC.`5280`.PolicyInformation.ID.anyPolicy
        var reached = Swift.Set((self.levels.last ?? [:]).keys)
        var found: Swift.Set<ISO.`8824`.`1`.ObjectIdentifier> = []
        if reached.contains(anyPolicy) {
            found.insert(anyPolicy)
        }
        for level in self.levels.reversed() {
            var above: Swift.Set<ISO.`8824`.`1`.ObjectIdentifier> = []
            for policy in reached {
                guard let node = level[policy] else { continue }
                if policy != anyPolicy, node.parents == [anyPolicy] {
                    found.insert(policy)
                }
                above.formUnion(node.parents)
            }
            reached = above
        }
        return found
    }
}
