public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path {
    public struct V2: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path {
    public var v2: Twilio.Messaging.Path.V2 { .init(contract: contract) }
}
