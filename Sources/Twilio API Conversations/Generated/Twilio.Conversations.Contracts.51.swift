public import Coder
public import IETF_RFC_3339
public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.User {
    public struct Conversation: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let userSid: String
        package let conversationSid: String
    }
}

extension Twilio.Conversations.Path.V1.User {
    public func conversation(_ conversationSid: String) -> Twilio.Conversations.Path.V1.User.Conversation { .init(contract: contract, userSid: userSid, conversationSid: conversationSid) }
}

extension Twilio.Conversations.Path.V1.User.Conversation {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1UserConversation {
        try await self.contract.v1.users.conversations.get(userSid: self.userSid, conversationSid: self.conversationSid)
    }

    public func update(
        notificationLevel: TwilioConversationsContracts1.V1.Users.Conversations.Request.Update.NotificationLevel? = nil,
        lastReadTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastReadMessageIndex: Int64? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1UserConversation {
        try await self.contract.v1.users.conversations.update(
            userSid: self.userSid,
            conversationSid: self.conversationSid,
            TwilioConversationsContracts1.V1.Users.Conversations.Request.Update(notificationLevel: notificationLevel, lastReadTimestamp: lastReadTimestamp, lastReadMessageIndex: lastReadMessageIndex)
        )
    }

    public func delete() async throws(Twilio.Conversations.Failure) { try await self.contract.v1.users.conversations.delete(userSid: self.userSid, conversationSid: self.conversationSid) }
}
