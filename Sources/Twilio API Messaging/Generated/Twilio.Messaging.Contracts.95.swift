public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path {
    public struct V3: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path {
    public var v3: Twilio.Messaging.Path.V3 { .init(contract: contract) }
}
