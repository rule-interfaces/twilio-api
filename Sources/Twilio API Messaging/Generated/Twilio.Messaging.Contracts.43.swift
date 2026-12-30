public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path {
    public struct V1: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path {
    public var v1: Twilio.Messaging.Path.V1 { .init(contract: contract) }
}
