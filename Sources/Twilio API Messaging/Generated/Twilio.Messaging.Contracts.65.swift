public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.LinkShortening {
    public struct MessagingServiceStep: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let messagingServiceSid: String
    }
}

extension Twilio.Messaging.Path.V1.LinkShortening {
    public func messagingService(_ messagingServiceSid: String) -> Twilio.Messaging.Path.V1.LinkShortening.MessagingServiceStep { .init(contract: contract, messagingServiceSid: messagingServiceSid) }
}
