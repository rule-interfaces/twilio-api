public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastTokenReceivedEvent: Hashable, Sendable, JSON.Coded {
        public var totalTokens: Int64?
        public var totalWords: Int64?

        public init(totalTokens: Int64? = nil, totalWords: Int64? = nil) {
            self.totalTokens = totalTokens
            self.totalWords = totalWords
        }
    }
}
