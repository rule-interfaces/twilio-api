public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.LinkShortening {
    public struct MessagingServices: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path.V1.LinkShortening {
    public var messagingServices: Twilio.Messaging.Path.V1.LinkShortening.MessagingServices { .init(contract: contract) }
}
