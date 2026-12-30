public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1 {
    public struct Tollfree: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path.V1 {
    public var tollfree: Twilio.Messaging.Path.V1.Tollfree { .init(contract: contract) }
}
