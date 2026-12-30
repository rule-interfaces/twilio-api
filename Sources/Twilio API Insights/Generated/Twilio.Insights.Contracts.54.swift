public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V2.Voice.Reports {
    public struct PhoneNumbers: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path.V2.Voice.Reports {
    public var phoneNumbers: Twilio.Insights.Path.V2.Voice.Reports.PhoneNumbers { .init(contract: contract) }
}
