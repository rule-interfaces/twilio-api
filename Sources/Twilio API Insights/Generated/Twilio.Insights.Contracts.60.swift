public import Twilio_API_Insights_Types

extension Twilio.Insights.Path {
    public struct V3: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path {
    public var v3: Twilio.Insights.Path.V3 { .init(contract: contract) }
}
