public import Twilio_API_Chat_Types

extension Twilio.Chat.Path {
    public struct V1: Sendable {
        package let contract: TwilioChatContracts.API
    }
}

extension Twilio.Chat.Path {
    public var v1: Twilio.Chat.Path.V1 { .init(contract: contract) }
}
