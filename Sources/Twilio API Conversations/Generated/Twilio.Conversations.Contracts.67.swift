public import Twilio_API_Conversations_Contracts_2

extension Twilio.Conversations.Path.V2.Conversation {
    public struct Context: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let conversationId: String
        package let contextId: String
    }
}

extension Twilio.Conversations.Path.V2.Conversation {
    public func context(_ contextId: String) -> Twilio.Conversations.Path.V2.Conversation.Context { .init(contract: contract, conversationId: conversationId, contextId: contextId) }
}

extension Twilio.Conversations.Path.V2.Conversation.Context {
    public func get() async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Contexts.Reply.Get {
        try await self.contract.v2.conversations.contexts.get(conversationId: self.conversationId, contextId: self.contextId)
    }

    public func delete() async throws(Twilio.Conversations.Failure) { try await self.contract.v2.conversations.contexts.delete(conversationId: self.conversationId, contextId: self.contextId) }
}
