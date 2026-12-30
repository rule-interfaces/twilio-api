public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Conversation {
    public struct Webhook: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let conversationSid: String
        package let sid: String
    }
}

extension Twilio.Conversations.Path.V1.Conversation {
    public func webhook(_ sid: String) -> Twilio.Conversations.Path.V1.Conversation.Webhook { .init(contract: contract, conversationSid: conversationSid, sid: sid) }
}

extension Twilio.Conversations.Path.V1.Conversation.Webhook {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConversationScopedWebhook {
        try await self.contract.v1.conversations.webhooks.get(conversationSid: self.conversationSid, sid: self.sid)
    }

    public func update(
        configurationUrl: String? = nil,
        configurationMethod: TwilioConversationsContracts1.V1.Conversations.Webhooks.Request.Update.ConfigurationMethod? = nil,
        configurationFilters: [String]? = nil,
        configurationTriggers: [String]? = nil,
        configurationFlowSid: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConversationScopedWebhook {
        try await self.contract.v1.conversations.webhooks.update(
            conversationSid: self.conversationSid,
            sid: self.sid,
            TwilioConversationsContracts1.V1.Conversations.Webhooks.Request.Update(
                configurationUrl: configurationUrl,
                configurationMethod: configurationMethod,
                configurationFilters: configurationFilters,
                configurationTriggers: configurationTriggers,
                configurationFlowSid: configurationFlowSid
            )
        )
    }

    public func delete() async throws(Twilio.Conversations.Failure) { try await self.contract.v1.conversations.webhooks.delete(conversationSid: self.conversationSid, sid: self.sid) }
}
