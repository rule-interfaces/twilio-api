public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V3 {
    public struct Service: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Chat.Path.V3 {
    public func service(_ serviceSid: String) -> Twilio.Chat.Path.V3.Service { .init(contract: contract, serviceSid: serviceSid) }
}
