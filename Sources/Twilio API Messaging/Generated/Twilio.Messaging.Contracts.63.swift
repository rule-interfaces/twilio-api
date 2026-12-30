public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.LinkShortening {
    public struct MessagingServiceConfiguration: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let messagingServiceSid: String
    }
}

extension Twilio.Messaging.Path.V1.LinkShortening {
    public func messagingServiceConfiguration(_ messagingServiceSid: String) -> Twilio.Messaging.Path.V1.LinkShortening.MessagingServiceConfiguration {
        .init(contract: contract, messagingServiceSid: messagingServiceSid)
    }
}
