public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Insights.QualityManagement {
    public struct Question: Sendable {
        package let contract: TwilioFlexContracts.API
        package let questionSid: String
    }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement {
    public func question(_ questionSid: String) -> Twilio.Flex.Path.V1.Insights.QualityManagement.Question { .init(contract: contract, questionSid: questionSid) }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement.Question {
    public func update(
        allowNa: Bool,
        categorySid: String? = nil,
        question: String? = nil,
        description: String? = nil,
        answerSetId: String? = nil
    ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsQuestionnairesQuestion {
        try await self.contract.v1.insights.qualityManagement.questions.update(
            questionSid: self.questionSid,
            TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions.Request.Update(
                allowNa: allowNa,
                categorySid: categorySid,
                question: question,
                description: description,
                answerSetId: answerSetId
            )
        )
    }

    public func delete() async throws(Twilio.Flex.Failure) { try await self.contract.v1.insights.qualityManagement.questions.delete(questionSid: self.questionSid) }
}
