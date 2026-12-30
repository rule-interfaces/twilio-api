public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V3 {
    public struct Services: Sendable {
        package let contract: TwilioChatContracts.API
    }
}

extension Twilio.Chat.Path.V3 {
    public var services: Twilio.Chat.Path.V3.Services { .init(contract: contract) }
}
