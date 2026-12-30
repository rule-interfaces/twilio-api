public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1 {
    public struct A2p: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path.V1 {
    public var a2p: Twilio.Messaging.Path.V1.A2p { .init(contract: contract) }
}
