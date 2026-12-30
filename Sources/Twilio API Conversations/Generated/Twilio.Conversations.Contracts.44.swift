public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Service.Conversation {
    public struct Webhook: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
        package let conversationSid: String
        package let sid: String
    }
}

extension Twilio.Conversations.Path.V1.Service.Conversation {
    public func webhook(_ sid: String) -> Twilio.Conversations.Path.V1.Service.Conversation.Webhook {
        .init(contract: contract, chatServiceSid: chatServiceSid, conversationSid: conversationSid, sid: sid)
    }
}

extension Twilio.Conversations.Path.V1.Service.Conversation.Webhook {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationScopedWebhook {
        try await self.contract.v1.services.conversations.webhooks.get(chatServiceSid: self.chatServiceSid, conversationSid: self.conversationSid, sid: self.sid)
    }

    public func update(
        configurationUrl: String? = nil,
        configurationMethod: TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Update.ConfigurationMethod? = nil,
        configurationFilters: [String]? = nil,
        configurationTriggers: [String]? = nil,
        configurationFlowSid: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationScopedWebhook {
        try await self.contract.v1.services.conversations.webhooks.update(
            chatServiceSid: self.chatServiceSid,
            conversationSid: self.conversationSid,
            sid: self.sid,
            TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Update(
                configurationUrl: configurationUrl,
                configurationMethod: configurationMethod,
                configurationFilters: configurationFilters,
                configurationTriggers: configurationTriggers,
                configurationFlowSid: configurationFlowSid
            )
        )
    }

    public func delete() async throws(Twilio.Conversations.Failure) {
        try await self.contract.v1.services.conversations.webhooks.delete(chatServiceSid: self.chatServiceSid, conversationSid: self.conversationSid, sid: self.sid)
    }
}
