public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V3.InsightsDomains {
    public struct Conversations: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path.V3.InsightsDomains {
    public var conversations: Twilio.Insights.Path.V3.InsightsDomains.Conversations { .init(contract: contract) }
}
