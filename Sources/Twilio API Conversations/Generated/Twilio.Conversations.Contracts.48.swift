public import Coder
public import IETF_RFC_3339
public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Service.User {
    public struct Conversation: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
        package let userSid: String
        package let conversationSid: String
    }
}

extension Twilio.Conversations.Path.V1.Service.User {
    public func conversation(_ conversationSid: String) -> Twilio.Conversations.Path.V1.Service.User.Conversation {
        .init(contract: contract, chatServiceSid: chatServiceSid, userSid: userSid, conversationSid: conversationSid)
    }
}

extension Twilio.Conversations.Path.V1.Service.User.Conversation {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceUserConversation {
        try await self.contract.v1.services.users.conversations.get(chatServiceSid: self.chatServiceSid, userSid: self.userSid, conversationSid: self.conversationSid)
    }

    public func update(
        notificationLevel: TwilioConversationsContracts1.V1.Services.Users.Conversations.Request.Update.NotificationLevel? = nil,
        lastReadTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastReadMessageIndex: Int64? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceUserConversation {
        try await self.contract.v1.services.users.conversations.update(
            chatServiceSid: self.chatServiceSid,
            userSid: self.userSid,
            conversationSid: self.conversationSid,
            TwilioConversationsContracts1.V1.Services.Users.Conversations.Request.Update(
                notificationLevel: notificationLevel,
                lastReadTimestamp: lastReadTimestamp,
                lastReadMessageIndex: lastReadMessageIndex
            )
        )
    }

    public func delete() async throws(Twilio.Conversations.Failure) {
        try await self.contract.v1.services.users.conversations.delete(chatServiceSid: self.chatServiceSid, userSid: self.userSid, conversationSid: self.conversationSid)
    }
}
