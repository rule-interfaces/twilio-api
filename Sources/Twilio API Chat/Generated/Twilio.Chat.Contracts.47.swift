public import Twilio_API_Chat_Types

extension Twilio.Chat.Path {
    public struct V2: Sendable {
        package let contract: TwilioChatContracts.API
    }
}

extension Twilio.Chat.Path {
    public var v2: Twilio.Chat.Path.V2 { .init(contract: contract) }
}
