public import Twilio_API_Insights_Types

extension Twilio.Insights {
    public struct Path: Sendable {
        package let contract: TwilioInsightsContracts.API

        public init(_ api: TwilioInsightsContracts.API) { contract = api }
    }
}
