public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LatencyEvent: Hashable, Sendable, JSON.Coded {
        public var latencyMs: Int64?

        public init(latencyMs: Int64? = nil) {
            self.latencyMs = latencyMs
        }
    }
}
