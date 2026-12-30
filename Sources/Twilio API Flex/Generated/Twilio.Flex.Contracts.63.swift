public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Insights.QualityManagement.Settings {
    public struct AnswerSets: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement.Settings {
    public var answerSets: Twilio.Flex.Path.V1.Insights.QualityManagement.Settings.AnswerSets { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement.Settings.AnswerSets {
    public func get() async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsSettingsAnswersets { try await self.contract.v1.insights.qualityManagement.settings.answerSets.get() }
}
