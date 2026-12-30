public import Twilio_API_Chat_Types

extension Twilio.Chat.Path {
    public struct V3: Sendable {
        package let contract: TwilioChatContracts.API
    }
}

extension Twilio.Chat.Path {
    public var v3: Twilio.Chat.Path.V3 { .init(contract: contract) }
}
