public import Twilio_API_Chat_Types

extension Twilio.Chat {
    public struct Path: Sendable {
        package let contract: TwilioChatContracts.API

        public init(_ api: TwilioChatContracts.API) { contract = api }
    }
}
