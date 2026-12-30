import Twilio_API_Conversations_Contracts_1
public import Twilio_API_Conversations_Types

extension Twilio.Conversations.Path.V1.Service.Conversation.Message {
    public struct Receipt: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
        package let conversationSid: String
        package let messageSid: String
        package let sid: String
    }
}

extension Twilio.Conversations.Path.V1.Service.Conversation.Message {
    public func receipt(_ sid: String) -> Twilio.Conversations.Path.V1.Service.Conversation.Message.Receipt {
        .init(contract: contract, chatServiceSid: chatServiceSid, conversationSid: conversationSid, messageSid: messageSid, sid: sid)
    }
}

extension Twilio.Conversations.Path.V1.Service.Conversation.Message.Receipt {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationMessageReceipt {
        try await self.contract.v1.services.conversations.messages.receipts.get(chatServiceSid: self.chatServiceSid, conversationSid: self.conversationSid, messageSid: self.messageSid, sid: self.sid)
    }
}
