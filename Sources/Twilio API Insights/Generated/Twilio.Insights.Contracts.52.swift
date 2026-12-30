public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V2 {
    public struct Voice: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path.V2 {
    public var voice: Twilio.Insights.Path.V2.Voice { .init(contract: contract) }
}
