public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Configuration {
    public struct Webhooks: Sendable {
        package let contract: TwilioConversationsContracts.API
    }
}

extension Twilio.Conversations.Path.V1.Configuration {
    public var webhooks: Twilio.Conversations.Path.V1.Configuration.Webhooks { .init(contract: contract) }
}

extension Twilio.Conversations.Path.V1.Configuration.Webhooks {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConfigurationWebhook { try await self.contract.v1.configuration.webhooks.get() }

    public func update(
        method: String? = nil,
        filters: [String]? = nil,
        preWebhookUrl: String? = nil,
        postWebhookUrl: String? = nil,
        target: TwilioConversationsContracts1.V1.Configuration.Webhooks.Request.Update.Target? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ConfigurationWebhook {
        try await self.contract.v1.configuration.webhooks.update(
            TwilioConversationsContracts1.V1.Configuration.Webhooks.Request.Update(method: method, filters: filters, preWebhookUrl: preWebhookUrl, postWebhookUrl: postWebhookUrl, target: target)
        )
    }
}
