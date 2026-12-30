public import Twilio_API_Conversations_Types

extension Twilio.Conversations {
    public struct Path: Sendable {
        package let contract: TwilioConversationsContracts.API

        public init(_ api: TwilioConversationsContracts.API) { contract = api }
    }
}
