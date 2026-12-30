public import Coder
public import IETF_RFC_3339
public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Conversation {
    public struct Message: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let conversationSid: String
        package let messageSid: String
    }
}

extension Twilio.Conversations.Path.V1.Conversation {
    public func message(_ messageSid: String) -> Twilio.Conversations.Path.V1.Conversation.Message { .init(contract: contract, conversationSid: conversationSid, messageSid: messageSid) }
}

extension Twilio.Conversations.Path.V1.Conversation.Message {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConversationMessage {
        try await self.contract.v1.conversations.messages.get(conversationSid: self.conversationSid, messageSid: self.messageSid)
    }

    public func update(
        author: String? = nil,
        body: String? = nil,
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        attributes: String? = nil,
        subject: String? = nil,
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Conversations.Messages.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConversationMessage {
        try await self.contract.v1.conversations.messages.update(
            conversationSid: self.conversationSid,
            messageSid: self.messageSid,
            TwilioConversationsContracts1.V1.Conversations.Messages.Request.UpdateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioConversationsContracts1.V1.Conversations.Messages.Request.Update(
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
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Conversations.Messages.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) {
        try await self.contract.v1.conversations.messages.delete(
            conversationSid: self.conversationSid,
            messageSid: self.messageSid,
            TwilioConversationsContracts1.V1.Conversations.Messages.Request.DeleteHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled)
        )
    }
}
