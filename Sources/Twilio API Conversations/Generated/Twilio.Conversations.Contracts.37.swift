public import Coder
public import IETF_RFC_3339
public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Service.Conversation {
    public struct Messages: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
        package let conversationSid: String
    }
}

extension Twilio.Conversations.Path.V1.Service.Conversation {
    public var messages: Twilio.Conversations.Path.V1.Service.Conversation.Messages { .init(contract: contract, chatServiceSid: chatServiceSid, conversationSid: conversationSid) }
}

extension Twilio.Conversations.Path.V1.Service.Conversation.Messages {
    public func list(
        order: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.ListQuery.Order? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.Conversations.Messages.Reply.List {
        try await self.contract.v1.services.conversations.messages.list(
            chatServiceSid: self.chatServiceSid,
            conversationSid: self.conversationSid,
            TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.ListQuery(order: order, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        author: String? = nil,
        body: String? = nil,
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        attributes: String? = nil,
        mediaSid: String? = nil,
        contentSid: String? = nil,
        contentVariables: String? = nil,
        subject: String? = nil,
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationMessage {
        try await self.contract.v1.services.conversations.messages.create(
            chatServiceSid: self.chatServiceSid,
            conversationSid: self.conversationSid,
            TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.CreateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.Create(
                author: author,
                body: body,
                dateCreated: dateCreated,
                dateUpdated: dateUpdated,
                attributes: attributes,
                mediaSid: mediaSid,
                contentSid: contentSid,
                contentVariables: contentVariables,
                subject: subject
            )
        )
    }
}
