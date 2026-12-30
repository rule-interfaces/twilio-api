public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Insights.QualityManagement {
    public struct Questionnaires: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement {
    public var questionnaires: Twilio.Flex.Path.V1.Insights.QualityManagement.Questionnaires { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement.Questionnaires {
    public func list(
        includeInactive: Bool? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Reply.List {
        try await self.contract.v1.insights.qualityManagement.questionnaires.list(
            TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Request.ListQuery(includeInactive: includeInactive, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(name: String, description: String? = nil, active: Bool? = nil, questionSids: [String]? = nil) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsQuestionnaires {
        try await self.contract.v1.insights.qualityManagement.questionnaires.create(
            TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires.Request.Create(name: name, description: description, active: active, questionSids: questionSids)
        )
    }
}
