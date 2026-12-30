public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V2.LinkShortening {
    public struct Domains: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path.V2.LinkShortening {
    public var domains: Twilio.Messaging.Path.V2.LinkShortening.Domains { .init(contract: contract) }
}
