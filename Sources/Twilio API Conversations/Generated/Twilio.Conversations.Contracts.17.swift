public import Coder
public import IETF_RFC_3339
public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Conversation {
    public struct Participants: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let conversationSid: String
    }
}

extension Twilio.Conversations.Path.V1.Conversation {
    public var participants: Twilio.Conversations.Path.V1.Conversation.Participants { .init(contract: contract, conversationSid: conversationSid) }
}

extension Twilio.Conversations.Path.V1.Conversation.Participants {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Conversations.Participants.Reply.List {
        try await self.contract.v1.conversations.participants.list(
            conversationSid: self.conversationSid,
            TwilioConversationsContracts1.V1.Conversations.Participants.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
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
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Conversations.Participants.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConversationParticipant {
        try await self.contract.v1.conversations.participants.create(
            conversationSid: self.conversationSid,
            TwilioConversationsContracts1.V1.Conversations.Participants.Request.CreateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioConversationsContracts1.V1.Conversations.Participants.Request.Create(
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
