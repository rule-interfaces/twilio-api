public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Insights.QualityManagement {
    public struct Category: Sendable {
        package let contract: TwilioFlexContracts.API
        package let categorySid: String
    }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement {
    public func category(_ categorySid: String) -> Twilio.Flex.Path.V1.Insights.QualityManagement.Category { .init(contract: contract, categorySid: categorySid) }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement.Category {
    public func update(name: String) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsQuestionnairesCategory {
        try await self.contract.v1.insights.qualityManagement.categories.update(
            categorySid: self.categorySid,
            TwilioFlexContracts.API.V1.Insights.QualityManagement.Categories.Request.Update(name: name)
        )
    }

    public func delete() async throws(Twilio.Flex.Failure) { try await self.contract.v1.insights.qualityManagement.categories.delete(categorySid: self.categorySid) }
}
