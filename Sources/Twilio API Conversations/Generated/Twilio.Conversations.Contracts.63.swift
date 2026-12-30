public import JSON
public import Twilio_API_Conversations_Contracts_2

extension Twilio.Conversations.Path.V2.Conversation {
    public struct Contexts: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let conversationId: String
    }
}

extension Twilio.Conversations.Path.V2.Conversation {
    public var contexts: Twilio.Conversations.Path.V2.Conversation.Contexts { .init(contract: contract, conversationId: conversationId) }
}

extension Twilio.Conversations.Path.V2.Conversation.Contexts {
    public func list(
        order: TwilioConversationsContracts2.V2.Conversations.Contexts.Request.ListQuery.Order? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Contexts.Reply.List {
        try await self.contract.v2.conversations.contexts.list(
            conversationId: self.conversationId,
            TwilioConversationsContracts2.V2.Conversations.Contexts.Request.ListQuery(order: order, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(data: JSON, idempotencyKey: String? = nil) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Contexts.Reply.Create {
        try await self.contract.v2.conversations.contexts.create(
            conversationId: self.conversationId,
            TwilioConversationsContracts2.V2.Conversations.Contexts.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            TwilioConversationsContracts2.V2.Conversations.Contexts.Request.Create(data: data)
        )
    }
}
