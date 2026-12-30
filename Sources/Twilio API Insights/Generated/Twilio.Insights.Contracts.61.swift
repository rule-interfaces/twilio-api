public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V3 {
    public struct InsightsDomains: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path.V3 {
    public var insightsDomains: Twilio.Insights.Path.V3.InsightsDomains { .init(contract: contract) }
}
