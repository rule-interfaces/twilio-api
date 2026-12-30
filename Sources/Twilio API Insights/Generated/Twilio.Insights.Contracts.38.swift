public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V1 {
    public struct Video: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path.V1 {
    public var video: Twilio.Insights.Path.V1.Video { .init(contract: contract) }
}
