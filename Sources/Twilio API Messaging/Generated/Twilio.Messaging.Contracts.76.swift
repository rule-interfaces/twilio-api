public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.Service {
    public struct Compliance: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Messaging.Path.V1.Service {
    public var compliance: Twilio.Messaging.Path.V1.Service.Compliance { .init(contract: contract, serviceSid: serviceSid) }
}
