public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V3.Service {
    public struct Channels: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Chat.Path.V3.Service {
    public var channels: Twilio.Chat.Path.V3.Service.Channels { .init(contract: contract, serviceSid: serviceSid) }
}
