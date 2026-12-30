public import Coder
public import IETF_RFC_3986
import Twilio_API_Conversations_Contracts_1
public import Twilio_API_Conversations_Types

extension Twilio.Conversations.Path.V1.Service.Configuration {
    public struct Webhooks: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
    }
}

extension Twilio.Conversations.Path.V1.Service.Configuration {
    public var webhooks: Twilio.Conversations.Path.V1.Service.Configuration.Webhooks { .init(contract: contract, chatServiceSid: chatServiceSid) }
}

extension Twilio.Conversations.Path.V1.Service.Configuration.Webhooks {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConfigurationServiceWebhookConfiguration {
        try await self.contract.v1.services.configuration.webhooks.get(chatServiceSid: self.chatServiceSid)
    }

    public func update(
        preWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        postWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        filters: [String]? = nil,
        method: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceConfigurationServiceWebhookConfiguration {
        try await self.contract.v1.services.configuration.webhooks.update(
            chatServiceSid: self.chatServiceSid,
            TwilioConversationsContracts1.V1.Services.Configuration.Webhooks.Request.Update(preWebhookUrl: preWebhookUrl, postWebhookUrl: postWebhookUrl, filters: filters, method: method)
        )
    }
}
