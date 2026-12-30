public import Twilio_API_Insights_Types

extension Twilio.Insights.Path {
    public struct V1: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path {
    public var v1: Twilio.Insights.Path.V1 { .init(contract: contract) }
}
