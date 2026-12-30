public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallSummaryCrelayTokenStats: Hashable, Sendable, JSON.Coded {
        public var total: Int64?
        public var tokensPerSecond: Twilio.Insights.CallSummaryCrelayRateStats?

        public init(total: Int64? = nil, tokensPerSecond: Twilio.Insights.CallSummaryCrelayRateStats? = nil) {
            self.total = total
            self.tokensPerSecond = tokensPerSecond
        }
    }
}
