public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path {
    public struct V1: Sendable {
        package let contract: TwilioIPMessagingContracts.API
    }
}

extension Twilio.IP.Messaging.Path {
    public var v1: Twilio.IP.Messaging.Path.V1 { .init(contract: contract) }
}
