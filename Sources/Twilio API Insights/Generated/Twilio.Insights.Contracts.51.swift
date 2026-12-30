public import Twilio_API_Insights_Types

extension Twilio.Insights.Path {
    public struct V2: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path {
    public var v2: Twilio.Insights.Path.V2 { .init(contract: contract) }
}
