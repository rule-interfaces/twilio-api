public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallSummaryCrelayRateStats: Hashable, Sendable, JSON.Coded {
        public var min: Double?
        public var max: Double?
        public var avg: Double?

        public init(min: Double? = nil, max: Double? = nil, avg: Double? = nil) {
            self.min = min
            self.max = max
            self.avg = avg
        }
    }
}
