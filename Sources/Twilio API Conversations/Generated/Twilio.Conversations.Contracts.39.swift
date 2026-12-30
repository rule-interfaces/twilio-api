public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Service.Conversation {
    public struct Webhooks: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
        package let conversationSid: String
    }
}

extension Twilio.Conversations.Path.V1.Service.Conversation {
    public var webhooks: Twilio.Conversations.Path.V1.Service.Conversation.Webhooks { .init(contract: contract, chatServiceSid: chatServiceSid, conversationSid: conversationSid) }
}

extension Twilio.Conversations.Path.V1.Service.Conversation.Webhooks {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Reply.List {
        try await self.contract.v1.services.conversations.webhooks.list(
            chatServiceSid: self.chatServiceSid,
            conversationSid: self.conversationSid,
            TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        target: TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Create.Target,
        configurationUrl: String? = nil,
        configurationMethod: TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Create.ConfigurationMethod? = nil,
        configurationFilters: [String]? = nil,
        configurationTriggers: [String]? = nil,
        configurationFlowSid: String? = nil,
        configurationReplayAfter: Int64? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConversationScopedWebhook {
        try await self.contract.v1.services.conversations.webhooks.create(
            chatServiceSid: self.chatServiceSid,
            conversationSid: self.conversationSid,
            TwilioConversationsContracts1.V1.Services.Conversations.Webhooks.Request.Create(
                target: target,
                configurationUrl: configurationUrl,
                configurationMethod: configurationMethod,
                configurationFilters: configurationFilters,
                configurationTriggers: configurationTriggers,
                configurationFlowSid: configurationFlowSid,
                configurationReplayAfter: configurationReplayAfter
            )
        )
    }
}
