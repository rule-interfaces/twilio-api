public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Insights.QualityManagement {
    public struct Categories: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement {
    public var categories: Twilio.Flex.Path.V1.Insights.QualityManagement.Categories { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement.Categories {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.Insights.QualityManagement.Categories.Reply.List {
        try await self.contract.v1.insights.qualityManagement.categories.list(
            TwilioFlexContracts.API.V1.Insights.QualityManagement.Categories.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(name: String) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsQuestionnairesCategory {
        try await self.contract.v1.insights.qualityManagement.categories.create(TwilioFlexContracts.API.V1.Insights.QualityManagement.Categories.Request.Create(name: name))
    }
}
