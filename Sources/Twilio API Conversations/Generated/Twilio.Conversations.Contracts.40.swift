public import Coder
public import IETF_RFC_3339
public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Service.Conversation {
    public struct Message: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
        package let conversationSid: String
        package let messageSid: String
    }
}

extension Twilio.Conversations.Path.V1.Service.Conversation {
    public func message(_ messageSid: String) -> Twilio.Conversations.Path.V1.Service.Conversation.Message {
        .init(contract: contract, chatServiceSid: chatServiceSid, conversationSid: conversationSid, messageSid: messageSid)
    }
}

extension Twilio.Conversations.Path.V1.Service.Conversation.Message {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationMessage {
        try await self.contract.v1.services.conversations.messages.get(chatServiceSid: self.chatServiceSid, conversationSid: self.conversationSid, messageSid: self.messageSid)
    }

    public func update(
        author: String? = nil,
        body: String? = nil,
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        attributes: String? = nil,
        subject: String? = nil,
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationMessage {
        try await self.contract.v1.services.conversations.messages.update(
            chatServiceSid: self.chatServiceSid,
            conversationSid: self.conversationSid,
            messageSid: self.messageSid,
            TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.UpdateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.Update(
                author: author,
                body: body,
                dateCreated: dateCreated,
                dateUpdated: dateUpdated,
                attributes: attributes,
                subject: subject
            )
        )
    }

    public func delete(
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) {
        try await self.contract.v1.services.conversations.messages.delete(
            chatServiceSid: self.chatServiceSid,
            conversationSid: self.conversationSid,
            messageSid: self.messageSid,
            TwilioConversationsContracts1.V1.Services.Conversations.Messages.Request.DeleteHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled)
        )
    }
}
