public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandedUseCaseDetail: Hashable, Sendable, JSON.Coded {
        public var useCase: String?
        public var enabledPhonenumbers: Int64?
        public var totalCalls: Int64?
        public var answerRate: Double?
        public var humanAnswerRate: Double?
        public var engagementRate: Double?

        public init(useCase: String? = nil, enabledPhonenumbers: Int64? = nil, totalCalls: Int64? = nil, answerRate: Double? = nil, humanAnswerRate: Double? = nil, engagementRate: Double? = nil) {
            self.useCase = useCase
            self.enabledPhonenumbers = enabledPhonenumbers
            self.totalCalls = totalCalls
            self.answerRate = answerRate
            self.humanAnswerRate = humanAnswerRate
            self.engagementRate = engagementRate
        }
    }
}
