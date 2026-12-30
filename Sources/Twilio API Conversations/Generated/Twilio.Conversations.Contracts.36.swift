public import Coder
public import IETF_RFC_3339
public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Service {
    public struct Conversation: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
        package let conversationSid: String
    }
}

extension Twilio.Conversations.Path.V1.Service {
    public func conversation(_ conversationSid: String) -> Twilio.Conversations.Path.V1.Service.Conversation {
        .init(contract: contract, chatServiceSid: chatServiceSid, conversationSid: conversationSid)
    }
}

extension Twilio.Conversations.Path.V1.Service.Conversation {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversation {
        try await self.contract.v1.services.conversations.get(chatServiceSid: self.chatServiceSid, conversationSid: self.conversationSid)
    }

    public func update(
        friendlyName: String? = nil,
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        attributes: String? = nil,
        messagingServiceSid: String? = nil,
        state: TwilioConversationsContracts1.V1.Services.Conversations.Request.Update.State? = nil,
        timersInactive: String? = nil,
        timersClosed: String? = nil,
        uniqueName: String? = nil,
        bindingsEmailAddress: String? = nil,
        bindingsEmailName: String? = nil,
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversation {
        try await self.contract.v1.services.conversations.update(
            chatServiceSid: self.chatServiceSid,
            conversationSid: self.conversationSid,
            TwilioConversationsContracts1.V1.Services.Conversations.Request.UpdateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioConversationsContracts1.V1.Services.Conversations.Request.Update(
                friendlyName: friendlyName,
                dateCreated: dateCreated,
                dateUpdated: dateUpdated,
                attributes: attributes,
                messagingServiceSid: messagingServiceSid,
                state: state,
                timersInactive: timersInactive,
                timersClosed: timersClosed,
                uniqueName: uniqueName,
                bindingsEmailAddress: bindingsEmailAddress,
                bindingsEmailName: bindingsEmailName
            )
        )
    }

    public func delete(
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) {
        try await self.contract.v1.services.conversations.delete(
            chatServiceSid: self.chatServiceSid,
            conversationSid: self.conversationSid,
            TwilioConversationsContracts1.V1.Services.Conversations.Request.DeleteHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled)
        )
    }
}
