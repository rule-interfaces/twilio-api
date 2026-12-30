public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path {
    public struct V2: Sendable {
        package let contract: TwilioIPMessagingContracts.API
    }
}

extension Twilio.IP.Messaging.Path {
    public var v2: Twilio.IP.Messaging.Path.V2 { .init(contract: contract) }
}
