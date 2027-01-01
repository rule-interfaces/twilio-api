public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Conversations_Contracts_2

extension Twilio.Conversations.Path.V2 {
    public struct Conversation: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let conversationId: String
    }
}

extension Twilio.Conversations.Path.V2 {
    public func conversation(_ conversationId: String) -> Twilio.Conversations.Path.V2.Conversation { .init(contract: contract, conversationId: conversationId) }
}

extension Twilio.Conversations.Path.V2.Conversation {
    public func get() async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Reply.Get {
        try await self.contract.v2.conversations.get(conversationId: self.conversationId)
    }

    public func update(
        status: TwilioConversationsContracts2.V2.Conversations.Request.Update.Status,
        name: String? = nil,
        metadata: [String: String]? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Reply.Update {
        try await self.contract.v2.conversations.update(
            conversationId: self.conversationId,
            TwilioConversationsContracts2.V2.Conversations.Request.Update(status: status, name: name, metadata: metadata)
        )
    }

    public func patch(
        name: String? = nil,
        status: TwilioConversationsContracts2.V2.Conversations.Request.Patch.Status? = nil,
        configuration: TwilioConversationsContracts2.V2.Conversations.Request.Patch.Configuration? = nil,
        metadata: [String: String?]? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Reply.Patch {
        try await self.contract.v2.conversations.patch(
            conversationId: self.conversationId,
            TwilioConversationsContracts2.V2.Conversations.Request.Patch(name: name, status: status, configuration: configuration, metadata: metadata)
        )
    }

    public func delete(idempotencyKey: String? = nil) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Reply.Delete {
        try await self.contract.v2.conversations.delete(conversationId: self.conversationId, TwilioConversationsContracts2.V2.Conversations.Request.DeleteHeaders(idempotencyKey: idempotencyKey)).body
    }

    public func deleteReply(
        idempotencyKey: String? = nil
    ) async throws(Twilio.Conversations.Failure)
        -> HTTP.Reply.Message<TwilioConversationsContracts2.V2.Conversations.Reply.DeleteHeaders, TwilioConversationsContracts2.V2.Conversations.Reply.Delete>
    {
        try await self.contract.v2.conversations.delete(conversationId: self.conversationId, TwilioConversationsContracts2.V2.Conversations.Request.DeleteHeaders(idempotencyKey: idempotencyKey))
    }
}
