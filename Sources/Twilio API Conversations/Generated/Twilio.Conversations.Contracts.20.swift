public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Conversation.Message {
    public struct Receipts: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let conversationSid: String
        package let messageSid: String
    }
}

extension Twilio.Conversations.Path.V1.Conversation.Message {
    public var receipts: Twilio.Conversations.Path.V1.Conversation.Message.Receipts { .init(contract: contract, conversationSid: conversationSid, messageSid: messageSid) }
}

extension Twilio.Conversations.Path.V1.Conversation.Message.Receipts {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Conversations.Messages.Receipts.Reply.List {
        try await self.contract.v1.conversations.messages.receipts.list(
            conversationSid: self.conversationSid,
            messageSid: self.messageSid,
            TwilioConversationsContracts1.V1.Conversations.Messages.Receipts.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
