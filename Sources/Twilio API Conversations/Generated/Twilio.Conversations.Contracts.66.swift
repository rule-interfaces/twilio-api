public import Twilio_API_Conversations_Contracts_2

extension Twilio.Conversations.Path.V2.Conversation {
    public struct Communication: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let conversationId: String
        package let id: String
    }
}

extension Twilio.Conversations.Path.V2.Conversation {
    public func communication(_ id: String) -> Twilio.Conversations.Path.V2.Conversation.Communication { .init(contract: contract, conversationId: conversationId, id: id) }
}

extension Twilio.Conversations.Path.V2.Conversation.Communication {
    public func get() async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Get {
        try await self.contract.v2.conversations.communications.get(conversationId: self.conversationId, id: self.id)
    }
}
