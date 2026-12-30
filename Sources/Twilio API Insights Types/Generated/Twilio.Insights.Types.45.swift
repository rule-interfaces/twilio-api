public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CategoryCapacity: Hashable, Sendable, JSON.Coded {
        public var consumed: Int64
        public var remaining: Int64

        public init(consumed: Int64, remaining: Int64) {
            self.consumed = consumed
            self.remaining = remaining
        }
    }
}
