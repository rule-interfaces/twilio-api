public import Twilio_API_Conversations_Contracts_2

extension Twilio.Conversations.Path.V2.Conversation {
    public struct Actions: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let conversationId: String
    }
}

extension Twilio.Conversations.Path.V2.Conversation {
    public var actions: Twilio.Conversations.Path.V2.Conversation.Actions { .init(contract: contract, conversationId: conversationId) }
}

extension Twilio.Conversations.Path.V2.Conversation.Actions {
    public func create(
        _ request: TwilioConversationsContracts2.V2.Conversations.Actions.Request.CreateBody
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Actions.Reply.Create {
        try await self.contract.v2.conversations.actions.create(conversationId: self.conversationId, request)
    }
}
