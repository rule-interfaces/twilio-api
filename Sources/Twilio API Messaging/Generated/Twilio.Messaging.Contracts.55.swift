public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.LinkShortening {
    public struct MessagingService: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path.V1.LinkShortening {
    public var messagingService: Twilio.Messaging.Path.V1.LinkShortening.MessagingService { .init(contract: contract) }
}
