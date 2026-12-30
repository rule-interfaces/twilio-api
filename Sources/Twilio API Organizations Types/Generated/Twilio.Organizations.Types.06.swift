public import JSON
public import JSON_Macros

extension Twilio.Organizations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimPatchOperation: Hashable, Sendable, JSON.Coded {
        public var op: String?
        public var path: String?
        public var value: JSON?

        public init(op: String? = nil, path: String? = nil, value: JSON? = nil) {
            self.op = op
            self.path = path
            self.value = value
        }
    }
}
