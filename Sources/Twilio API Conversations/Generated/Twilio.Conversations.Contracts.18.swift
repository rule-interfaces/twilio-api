public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Conversation {
    public struct Webhooks: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let conversationSid: String
    }
}

extension Twilio.Conversations.Path.V1.Conversation {
    public var webhooks: Twilio.Conversations.Path.V1.Conversation.Webhooks { .init(contract: contract, conversationSid: conversationSid) }
}

extension Twilio.Conversations.Path.V1.Conversation.Webhooks {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Conversations.Webhooks.Reply.List {
        try await self.contract.v1.conversations.webhooks.list(
            conversationSid: self.conversationSid,
            TwilioConversationsContracts1.V1.Conversations.Webhooks.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        target: TwilioConversationsContracts1.V1.Conversations.Webhooks.Request.Create.Target,
        configurationUrl: String? = nil,
        configurationMethod: TwilioConversationsContracts1.V1.Conversations.Webhooks.Request.Create.ConfigurationMethod? = nil,
        configurationFilters: [String]? = nil,
        configurationTriggers: [String]? = nil,
        configurationFlowSid: String? = nil,
        configurationReplayAfter: Int64? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConversationScopedWebhook {
        try await self.contract.v1.conversations.webhooks.create(
            conversationSid: self.conversationSid,
            TwilioConversationsContracts1.V1.Conversations.Webhooks.Request.Create(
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
