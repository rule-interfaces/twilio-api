import Twilio_API_Conversations_Contracts_1
public import Twilio_API_Conversations_Types

extension Twilio.Conversations.Path.V1.Conversation.Message {
    public struct Receipt: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let conversationSid: String
        package let messageSid: String
        package let sid: String
    }
}

extension Twilio.Conversations.Path.V1.Conversation.Message {
    public func receipt(_ sid: String) -> Twilio.Conversations.Path.V1.Conversation.Message.Receipt { .init(contract: contract, conversationSid: conversationSid, messageSid: messageSid, sid: sid) }
}

extension Twilio.Conversations.Path.V1.Conversation.Message.Receipt {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConversationMessageReceipt {
        try await self.contract.v1.conversations.messages.receipts.get(conversationSid: self.conversationSid, messageSid: self.messageSid, sid: self.sid)
    }
}
