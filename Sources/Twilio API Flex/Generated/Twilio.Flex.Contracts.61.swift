public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Insights.QualityManagement {
    public struct Questions: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement {
    public var questions: Twilio.Flex.Path.V1.Insights.QualityManagement.Questions { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement.Questions {
    public func list(
        categorySid: [String]? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Reply.List {
        try await self.contract.v1.insights.qualityManagement.questions.list(
            TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Request.ListQuery(categorySid: categorySid, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        categorySid: String,
        question: String,
        answerSetId: String,
        allowNa: Bool,
        description: String? = nil
    ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsQuestionnairesQuestion {
        try await self.contract.v1.insights.qualityManagement.questions.create(
            TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Request.Create(
                categorySid: categorySid,
                question: question,
                answerSetId: answerSetId,
                allowNa: allowNa,
                description: description
            )
        )
    }
}
