public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Insights.QualityManagement {
    public struct Questionnaire: Sendable {
        package let contract: TwilioFlexContracts.API
        package let questionnaireSid: String
    }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement {
    public func questionnaire(_ questionnaireSid: String) -> Twilio.Flex.Path.V1.Insights.QualityManagement.Questionnaire { .init(contract: contract, questionnaireSid: questionnaireSid) }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement.Questionnaire {
    public func get() async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsQuestionnaires {
        try await self.contract.v1.insights.qualityManagement.questionnaires.get(questionnaireSid: self.questionnaireSid)
    }

    public func update(active: Bool, name: String? = nil, description: String? = nil, questionSids: [String]? = nil) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsQuestionnaires {
        try await self.contract.v1.insights.qualityManagement.questionnaires.update(
            questionnaireSid: self.questionnaireSid,
            TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Request.Update(active: active, name: name, description: description, questionSids: questionSids)
        )
    }

    public func delete() async throws(Twilio.Flex.Failure) { try await self.contract.v1.insights.qualityManagement.questionnaires.delete(questionnaireSid: self.questionnaireSid) }
}
