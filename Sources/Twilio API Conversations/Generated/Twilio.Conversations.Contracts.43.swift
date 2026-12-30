public import Coder
public import IETF_RFC_3339
public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Service.Conversation {
    public struct Participant: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
        package let conversationSid: String
        package let sid: String
    }
}

extension Twilio.Conversations.Path.V1.Service.Conversation {
    public func participant(_ sid: String) -> Twilio.Conversations.Path.V1.Service.Conversation.Participant {
        .init(contract: contract, chatServiceSid: chatServiceSid, conversationSid: conversationSid, sid: sid)
    }
}

extension Twilio.Conversations.Path.V1.Service.Conversation.Participant {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationParticipant {
        try await self.contract.v1.services.conversations.participants.get(chatServiceSid: self.chatServiceSid, conversationSid: self.conversationSid, sid: self.sid)
    }

    public func update(
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        identity: String? = nil,
        attributes: String? = nil,
        roleSid: String? = nil,
        messagingBindingProxyAddress: String? = nil,
        messagingBindingProjectedAddress: String? = nil,
        lastReadMessageIndex: Int64? = nil,
        lastReadTimestamp: String? = nil,
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationParticipant {
        try await self.contract.v1.services.conversations.participants.update(
            chatServiceSid: self.chatServiceSid,
            conversationSid: self.conversationSid,
            sid: self.sid,
            TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.UpdateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.Update(
                dateCreated: dateCreated,
                dateUpdated: dateUpdated,
                identity: identity,
                attributes: attributes,
                roleSid: roleSid,
                messagingBindingProxyAddress: messagingBindingProxyAddress,
                messagingBindingProjectedAddress: messagingBindingProjectedAddress,
                lastReadMessageIndex: lastReadMessageIndex,
                lastReadTimestamp: lastReadTimestamp
            )
        )
    }

    public func delete(
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) {
        try await self.contract.v1.services.conversations.participants.delete(
            chatServiceSid: self.chatServiceSid,
            conversationSid: self.conversationSid,
            sid: self.sid,
            TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.DeleteHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled)
        )
    }
}
