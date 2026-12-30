public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V3.ControlPlane.ConversationInsights {
    public struct CustomFieldMappingsCapacity: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path.V3.ControlPlane.ConversationInsights {
    public var customFieldMappingsCapacity: Twilio.Insights.Path.V3.ControlPlane.ConversationInsights.CustomFieldMappingsCapacity { .init(contract: contract) }
}

extension Twilio.Insights.Path.V3.ControlPlane.ConversationInsights.CustomFieldMappingsCapacity {
    public func get() async throws(Twilio.Insights.Failure) -> Twilio.Insights.CustomFieldCapacity { try await self.contract.v3.controlPlane.conversationInsights.customFieldMappingsCapacity.get() }
}
