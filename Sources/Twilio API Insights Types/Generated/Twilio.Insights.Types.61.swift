public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceIntegrityCallsPerBundle: Hashable, Sendable, JSON.Coded {
        public var bundleSid: String?
        public var enabledPhonenumbers: Int64?
        public var totalCalls: Int64?
        public var answerRate: Double?
        public var humanAnswerRate: Double?

        public init(bundleSid: String? = nil, enabledPhonenumbers: Int64? = nil, totalCalls: Int64? = nil, answerRate: Double? = nil, humanAnswerRate: Double? = nil) {
            self.bundleSid = bundleSid
            self.enabledPhonenumbers = enabledPhonenumbers
            self.totalCalls = totalCalls
            self.answerRate = answerRate
            self.humanAnswerRate = humanAnswerRate
        }
    }
}
