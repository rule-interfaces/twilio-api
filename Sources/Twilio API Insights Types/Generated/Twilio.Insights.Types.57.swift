public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandedCalling: Hashable, Sendable, JSON.Coded {
        public var totalBrandedCalls: Int64?
        public var percentBrandedCalls: Double?
        public var answerRate: Double?
        public var humanAnswerRate: Double?
        public var engagementRate: Double?
        public var byUseCase: [Twilio.Insights.BrandedUseCaseDetail]?

        public init(
            totalBrandedCalls: Int64? = nil,
            percentBrandedCalls: Double? = nil,
            answerRate: Double? = nil,
            humanAnswerRate: Double? = nil,
            engagementRate: Double? = nil,
            byUseCase: [Twilio.Insights.BrandedUseCaseDetail]? = nil
        ) {
            self.totalBrandedCalls = totalBrandedCalls
            self.percentBrandedCalls = percentBrandedCalls
            self.answerRate = answerRate
            self.humanAnswerRate = humanAnswerRate
            self.engagementRate = engagementRate
            self.byUseCase = byUseCase
        }
    }
}
