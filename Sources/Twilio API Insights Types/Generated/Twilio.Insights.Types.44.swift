public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntelligenceOperatorSourceUpdate: Hashable, Sendable, JSON.Coded {
        public var field: String?

        public init(field: String? = nil) {
            self.field = field
        }
    }
}
