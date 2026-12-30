public import Coder
public import IETF_RFC_3339
public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Conversation {
    public struct Participant: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let conversationSid: String
        package let sid: String
    }
}

extension Twilio.Conversations.Path.V1.Conversation {
    public func participant(_ sid: String) -> Twilio.Conversations.Path.V1.Conversation.Participant { .init(contract: contract, conversationSid: conversationSid, sid: sid) }
}

extension Twilio.Conversations.Path.V1.Conversation.Participant {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConversationParticipant {
        try await self.contract.v1.conversations.participants.get(conversationSid: self.conversationSid, sid: self.sid)
    }

    public func update(
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        attributes: String? = nil,
        roleSid: String? = nil,
        messagingBindingProxyAddress: String? = nil,
        messagingBindingProjectedAddress: String? = nil,
        identity: String? = nil,
        lastReadMessageIndex: Int64? = nil,
        lastReadTimestamp: String? = nil,
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Conversations.Participants.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConversationParticipant {
        try await self.contract.v1.conversations.participants.update(
            conversationSid: self.conversationSid,
            sid: self.sid,
            TwilioConversationsContracts1.V1.Conversations.Participants.Request.UpdateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioConversationsContracts1.V1.Conversations.Participants.Request.Update(
                dateCreated: dateCreated,
                dateUpdated: dateUpdated,
                attributes: attributes,
                roleSid: roleSid,
                messagingBindingProxyAddress: messagingBindingProxyAddress,
                messagingBindingProjectedAddress: messagingBindingProjectedAddress,
                identity: identity,
                lastReadMessageIndex: lastReadMessageIndex,
                lastReadTimestamp: lastReadTimestamp
            )
        )
    }

    public func delete(
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Conversations.Participants.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) {
        try await self.contract.v1.conversations.participants.delete(
            conversationSid: self.conversationSid,
            sid: self.sid,
            TwilioConversationsContracts1.V1.Conversations.Participants.Request.DeleteHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled)
        )
    }
}
