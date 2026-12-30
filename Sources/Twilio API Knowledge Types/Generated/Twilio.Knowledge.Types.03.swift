public import JSON
public import JSON_Macros

extension Twilio.Knowledge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceCreatePolicyRequest: Hashable, Sendable, JSON.Coded {
        public var policyDetails: JSON
        public var description: String?
        public var id: String?
        public var name: String?
        public var type: String?

        public init(policyDetails: JSON, description: String? = nil, id: String? = nil, name: String? = nil, type: String? = nil) {
            self.policyDetails = policyDetails
            self.description = description
            self.id = id
            self.name = name
            self.type = type
        }
    }
}
