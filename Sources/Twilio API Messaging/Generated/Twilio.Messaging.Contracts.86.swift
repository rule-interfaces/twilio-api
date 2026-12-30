public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V2 {
    public struct Indicators: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path.V2 {
    public var indicators: Twilio.Messaging.Path.V2.Indicators { .init(contract: contract) }
}
