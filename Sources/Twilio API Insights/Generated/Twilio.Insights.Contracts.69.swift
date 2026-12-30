public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V3.ControlPlane {
    public struct ConversationInsights: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path.V3.ControlPlane {
    public var conversationInsights: Twilio.Insights.Path.V3.ControlPlane.ConversationInsights { .init(contract: contract) }
}
