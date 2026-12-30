public import JSON
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V3Operator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: Int64?
        public var parameters: JSON?

        public init(id: String, version: Int64? = nil, parameters: JSON? = nil) {
            self.id = id
            self.version = version
            self.parameters = parameters
        }
    }
}
