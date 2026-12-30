public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallSummaryCrelayWordStats: Hashable, Sendable, JSON.Coded {
        public var total: Int64?
        public var wordsPerMinute: Twilio.Insights.CallSummaryCrelayRateStats?

        public init(total: Int64? = nil, wordsPerMinute: Twilio.Insights.CallSummaryCrelayRateStats? = nil) {
            self.total = total
            self.wordsPerMinute = wordsPerMinute
        }
    }
}
