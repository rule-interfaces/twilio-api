public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V2 {
    public struct LinkShortening: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path.V2 {
    public var linkShortening: Twilio.Messaging.Path.V2.LinkShortening { .init(contract: contract) }
}
