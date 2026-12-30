public import Coder
public import IETF_RFC_3986
public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V1 {
    public struct Service: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Chat.Path.V1 {
    public func service(_ serviceSid: String) -> Twilio.Chat.Path.V1.Service { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Chat.Path.V1.Service {
    public func get() async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1Service { try await self.contract.v1.services.get(serviceSid: self.serviceSid) }

    public func update(
        friendlyName: String? = nil,
        defaultServiceRoleSid: String? = nil,
        defaultChannelRoleSid: String? = nil,
        defaultChannelCreatorRoleSid: String? = nil,
        readStatusEnabled: Bool? = nil,
        reachabilityEnabled: Bool? = nil,
        typingIndicatorTimeout: Int64? = nil,
        consumptionReportInterval: Int64? = nil,
        notificationsNewMessageEnabled: Bool? = nil,
        notificationsNewMessageTemplate: String? = nil,
        notificationsAddedToChannelEnabled: Bool? = nil,
        notificationsAddedToChannelTemplate: String? = nil,
        notificationsRemovedFromChannelEnabled: Bool? = nil,
        notificationsRemovedFromChannelTemplate: String? = nil,
        notificationsInvitedToChannelEnabled: Bool? = nil,
        notificationsInvitedToChannelTemplate: String? = nil,
        preWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        postWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhookMethod: TwilioChatContracts.API.V1.Services.Request.Update.WebhookMethod? = nil,
        webhookFilters: [String]? = nil,
        webhooksOnMessageSendUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhooksOnMessageSendMethod: TwilioChatContracts.API.V1.Services.Request.Update.WebhooksOnMessageSendMethod? = nil,
        webhooksOnMessageUpdateUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhooksOnMessageUpdateMethod: TwilioChatContracts.API.V1.Services.Request.Update.WebhooksOnMessageUpdateMethod? = nil,
        webhooksOnMessageRemoveUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhooksOnMessageRemoveMethod: TwilioChatContracts.API.V1.Services.Request.Update.WebhooksOnMessageRemoveMethod? = nil,
        webhooksOnChannelAddUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhooksOnChannelAddMethod: TwilioChatContracts.API.V1.Services.Request.Update.WebhooksOnChannelAddMethod? = nil,
        webhooksOnChannelDestroyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhooksOnChannelDestroyMethod: TwilioChatContracts.API.V1.Services.Request.Update.WebhooksOnChannelDestroyMethod? = nil,
        webhooksOnChannelUpdateUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhooksOnChannelUpdateMethod: TwilioChatContracts.API.V1.Services.Request.Update.WebhooksOnChannelUpdateMethod? = nil,
        webhooksOnMemberAddUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhooksOnMemberAddMethod: TwilioChatContracts.API.V1.Services.Request.Update.WebhooksOnMemberAddMethod? = nil,
        webhooksOnMemberRemoveUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhooksOnMemberRemoveMethod: TwilioChatContracts.API.V1.Services.Request.Update.WebhooksOnMemberRemoveMethod? = nil,
        webhooksOnMessageSentUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhooksOnMessageSentMethod: TwilioChatContracts.API.V1.Services.Request.Update.WebhooksOnMessageSentMethod? = nil,
        webhooksOnMessageUpdatedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhooksOnMessageUpdatedMethod: TwilioChatContracts.API.V1.Services.Request.Update.WebhooksOnMessageUpdatedMethod? = nil,
        webhooksOnMessageRemovedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhooksOnMessageRemovedMethod: TwilioChatContracts.API.V1.Services.Request.Update.WebhooksOnMessageRemovedMethod? = nil,
        webhooksOnChannelAddedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhooksOnChannelAddedMethod: TwilioChatContracts.API.V1.Services.Request.Update.WebhooksOnChannelAddedMethod? = nil,
        webhooksOnChannelDestroyedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhooksOnChannelDestroyedMethod: TwilioChatContracts.API.V1.Services.Request.Update.WebhooksOnChannelDestroyedMethod? = nil,
        webhooksOnChannelUpdatedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhooksOnChannelUpdatedMethod: TwilioChatContracts.API.V1.Services.Request.Update.WebhooksOnChannelUpdatedMethod? = nil,
        webhooksOnMemberAddedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhooksOnMemberAddedMethod: TwilioChatContracts.API.V1.Services.Request.Update.WebhooksOnMemberAddedMethod? = nil,
        webhooksOnMemberRemovedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhooksOnMemberRemovedMethod: TwilioChatContracts.API.V1.Services.Request.Update.WebhooksOnMemberRemovedMethod? = nil,
        limitsChannelMembers: Int64? = nil,
        limitsUserChannels: Int64? = nil
    ) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1Service {
        try await self.contract.v1.services.update(
            serviceSid: self.serviceSid,
            TwilioChatContracts.API.V1.Services.Request.Update(
                friendlyName: friendlyName,
                defaultServiceRoleSid: defaultServiceRoleSid,
                defaultChannelRoleSid: defaultChannelRoleSid,
                defaultChannelCreatorRoleSid: defaultChannelCreatorRoleSid,
                readStatusEnabled: readStatusEnabled,
                reachabilityEnabled: reachabilityEnabled,
                typingIndicatorTimeout: typingIndicatorTimeout,
                consumptionReportInterval: consumptionReportInterval,
                notificationsNewMessageEnabled: notificationsNewMessageEnabled,
                notificationsNewMessageTemplate: notificationsNewMessageTemplate,
                notificationsAddedToChannelEnabled: notificationsAddedToChannelEnabled,
                notificationsAddedToChannelTemplate: notificationsAddedToChannelTemplate,
                notificationsRemovedFromChannelEnabled: notificationsRemovedFromChannelEnabled,
                notificationsRemovedFromChannelTemplate: notificationsRemovedFromChannelTemplate,
                notificationsInvitedToChannelEnabled: notificationsInvitedToChannelEnabled,
                notificationsInvitedToChannelTemplate: notificationsInvitedToChannelTemplate,
                preWebhookUrl: preWebhookUrl,
                postWebhookUrl: postWebhookUrl,
                webhookMethod: webhookMethod,
                webhookFilters: webhookFilters,
                webhooksOnMessageSendUrl: webhooksOnMessageSendUrl,
                webhooksOnMessageSendMethod: webhooksOnMessageSendMethod,
                webhooksOnMessageUpdateUrl: webhooksOnMessageUpdateUrl,
                webhooksOnMessageUpdateMethod: webhooksOnMessageUpdateMethod,
                webhooksOnMessageRemoveUrl: webhooksOnMessageRemoveUrl,
                webhooksOnMessageRemoveMethod: webhooksOnMessageRemoveMethod,
                webhooksOnChannelAddUrl: webhooksOnChannelAddUrl,
                webhooksOnChannelAddMethod: webhooksOnChannelAddMethod,
                webhooksOnChannelDestroyUrl: webhooksOnChannelDestroyUrl,
                webhooksOnChannelDestroyMethod: webhooksOnChannelDestroyMethod,
                webhooksOnChannelUpdateUrl: webhooksOnChannelUpdateUrl,
                webhooksOnChannelUpdateMethod: webhooksOnChannelUpdateMethod,
                webhooksOnMemberAddUrl: webhooksOnMemberAddUrl,
                webhooksOnMemberAddMethod: webhooksOnMemberAddMethod,
                webhooksOnMemberRemoveUrl: webhooksOnMemberRemoveUrl,
                webhooksOnMemberRemoveMethod: webhooksOnMemberRemoveMethod,
                webhooksOnMessageSentUrl: webhooksOnMessageSentUrl,
                webhooksOnMessageSentMethod: webhooksOnMessageSentMethod,
                webhooksOnMessageUpdatedUrl: webhooksOnMessageUpdatedUrl,
                webhooksOnMessageUpdatedMethod: webhooksOnMessageUpdatedMethod,
                webhooksOnMessageRemovedUrl: webhooksOnMessageRemovedUrl,
                webhooksOnMessageRemovedMethod: webhooksOnMessageRemovedMethod,
                webhooksOnChannelAddedUrl: webhooksOnChannelAddedUrl,
                webhooksOnChannelAddedMethod: webhooksOnChannelAddedMethod,
                webhooksOnChannelDestroyedUrl: webhooksOnChannelDestroyedUrl,
                webhooksOnChannelDestroyedMethod: webhooksOnChannelDestroyedMethod,
                webhooksOnChannelUpdatedUrl: webhooksOnChannelUpdatedUrl,
                webhooksOnChannelUpdatedMethod: webhooksOnChannelUpdatedMethod,
                webhooksOnMemberAddedUrl: webhooksOnMemberAddedUrl,
                webhooksOnMemberAddedMethod: webhooksOnMemberAddedMethod,
                webhooksOnMemberRemovedUrl: webhooksOnMemberRemovedUrl,
                webhooksOnMemberRemovedMethod: webhooksOnMemberRemovedMethod,
                limitsChannelMembers: limitsChannelMembers,
                limitsUserChannels: limitsUserChannels
            )
        )
    }

    public func delete() async throws(Twilio.Chat.Failure) { try await self.contract.v1.services.delete(serviceSid: self.serviceSid) }
}
