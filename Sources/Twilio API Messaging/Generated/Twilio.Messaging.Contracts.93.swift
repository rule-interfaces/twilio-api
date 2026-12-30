public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V2.LinkShortening {
    public struct Domain: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let domainSid: String
    }
}

extension Twilio.Messaging.Path.V2.LinkShortening {
    public func domain(_ domainSid: String) -> Twilio.Messaging.Path.V2.LinkShortening.Domain { .init(contract: contract, domainSid: domainSid) }
}
