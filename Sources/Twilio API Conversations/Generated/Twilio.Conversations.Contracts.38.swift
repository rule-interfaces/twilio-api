public import Coder
public import IETF_RFC_3339
public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Service.Conversation {
    public struct Participants: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
        package let conversationSid: String
    }
}

extension Twilio.Conversations.Path.V1.Service.Conversation {
    public var participants: Twilio.Conversations.Path.V1.Service.Conversation.Participants { .init(contract: contract, chatServiceSid: chatServiceSid, conversationSid: conversationSid) }
}

extension Twilio.Conversations.Path.V1.Service.Conversation.Participants {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.Conversations.Participants.Reply.List {
        try await self.contract.v1.services.conversations.participants.list(
            chatServiceSid: self.chatServiceSid,
            conversationSid: self.conversationSid,
            TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        identity: String? = nil,
        messagingBindingAddress: String? = nil,
        messagingBindingProxyAddress: String? = nil,
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        attributes: String? = nil,
        messagingBindingProjectedAddress: String? = nil,
        roleSid: String? = nil,
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationParticipant {
        try await self.contract.v1.services.conversations.participants.create(
            chatServiceSid: self.chatServiceSid,
            conversationSid: self.conversationSid,
            TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.CreateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioConversationsContracts1.V1.Services.Conversations.Participants.Request.Create(
                identity: identity,
                messagingBindingAddress: messagingBindingAddress,
                messagingBindingProxyAddress: messagingBindingProxyAddress,
                dateCreated: dateCreated,
                dateUpdated: dateUpdated,
                attributes: attributes,
                messagingBindingProjectedAddress: messagingBindingProjectedAddress,
                roleSid: roleSid
            )
        )
    }
}
