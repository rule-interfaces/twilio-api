public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V2 {
    public struct Channels: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path.V2 {
    public var channels: Twilio.Messaging.Path.V2.Channels { .init(contract: contract) }
}
