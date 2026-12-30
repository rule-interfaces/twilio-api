public import JSON
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperatorOverride: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var parameters: JSON

        public init(id: String, parameters: JSON) {
            self.id = id
            self.parameters = parameters
        }
    }
}
