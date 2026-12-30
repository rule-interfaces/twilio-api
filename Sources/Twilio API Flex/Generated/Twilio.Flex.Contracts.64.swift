public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Insights.QualityManagement.Settings {
    public struct CommentTags: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement.Settings {
    public var commentTags: Twilio.Flex.Path.V1.Insights.QualityManagement.Settings.CommentTags { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement.Settings.CommentTags {
    public func get() async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsSettingsComment { try await self.contract.v1.insights.qualityManagement.settings.commentTags.get() }
}
