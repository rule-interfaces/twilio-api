public import Twilio_API_Conversations_Contracts_2

extension Twilio.Conversations.Path.V2.Conversation {
    public struct Action: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let conversationId: String
        package let actionId: String
    }
}

extension Twilio.Conversations.Path.V2.Conversation {
    public func action(_ actionId: String) -> Twilio.Conversations.Path.V2.Conversation.Action { .init(contract: contract, conversationId: conversationId, actionId: actionId) }
}

extension Twilio.Conversations.Path.V2.Conversation.Action {
    public func get() async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Actions.Reply.Get {
        try await self.contract.v2.conversations.actions.get(conversationId: self.conversationId, actionId: self.actionId)
    }
}
