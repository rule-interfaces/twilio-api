public import JSON
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageCostEstimateRange: Hashable, Sendable, JSON.Coded {
        public var lower: Double?
        public var upper: Double?

        public init(lower: Double? = nil, upper: Double? = nil) {
            self.lower = lower
            self.upper = upper
        }
    }
}
