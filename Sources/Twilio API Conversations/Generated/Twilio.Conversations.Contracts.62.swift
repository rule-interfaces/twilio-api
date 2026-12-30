public import Coder
public import IETF_RFC_3339
public import Twilio_API_Conversations_Contracts_2

extension Twilio.Conversations.Path.V2.Conversation {
    public struct Communications: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let conversationId: String
    }
}

extension Twilio.Conversations.Path.V2.Conversation {
    public var communications: Twilio.Conversations.Path.V2.Conversation.Communications { .init(contract: contract, conversationId: conversationId) }
}

extension Twilio.Conversations.Path.V2.Conversation.Communications {
    public func list(
        channelId: String? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Communications.Reply.List {
        try await self.contract.v2.conversations.communications.list(
            conversationId: self.conversationId,
            TwilioConversationsContracts2.V2.Conversations.Communications.Request.ListQuery(channelId: channelId, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        author: TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Author,
        content: TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Content,
        recipients: [TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create.Recipients],
        channelId: String? = nil,
        resourceId: String? = nil,
        occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Communications.Reply.Create {
        try await self.contract.v2.conversations.communications.create(
            conversationId: self.conversationId,
            TwilioConversationsContracts2.V2.Conversations.Communications.Request.Create(
                author: author,
                content: content,
                recipients: recipients,
                channelId: channelId,
                resourceId: resourceId,
                occurredAt: occurredAt
            )
        )
    }
}
