public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.LinkShortening.Domain {
    public struct MessagingServices: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let domainSid: String
    }
}

extension Twilio.Messaging.Path.V1.LinkShortening.Domain {
    public var messagingServices: Twilio.Messaging.Path.V1.LinkShortening.Domain.MessagingServices { .init(contract: contract, domainSid: domainSid) }
}
