public import Coder
public import IETF_RFC_3986
public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V2 {
    public struct Service: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Chat.Path.V2 {
    public func service(_ serviceSid: String) -> Twilio.Chat.Path.V2.Service { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Chat.Path.V2.Service {
    public func get() async throws(Twilio.Chat.Failure) -> Twilio.Chat.V2Service { try await self.contract.v2.services.get(serviceSid: self.serviceSid) }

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
        notificationsNewMessageSound: String? = nil,
        notificationsNewMessageBadgeCountEnabled: Bool? = nil,
        notificationsAddedToChannelEnabled: Bool? = nil,
        notificationsAddedToChannelTemplate: String? = nil,
        notificationsAddedToChannelSound: String? = nil,
        notificationsRemovedFromChannelEnabled: Bool? = nil,
        notificationsRemovedFromChannelTemplate: String? = nil,
        notificationsRemovedFromChannelSound: String? = nil,
        notificationsInvitedToChannelEnabled: Bool? = nil,
        notificationsInvitedToChannelTemplate: String? = nil,
        notificationsInvitedToChannelSound: String? = nil,
        preWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        postWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        webhookMethod: TwilioChatContracts.API.V2.Services.Request.Update.WebhookMethod? = nil,
        webhookFilters: [String]? = nil,
        limitsChannelMembers: Int64? = nil,
        limitsUserChannels: Int64? = nil,
        mediaCompatibilityMessage: String? = nil,
        preWebhookRetryCount: Int64? = nil,
        postWebhookRetryCount: Int64? = nil,
        notificationsLogEnabled: Bool? = nil
    ) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V2Service {
        try await self.contract.v2.services.update(
            serviceSid: self.serviceSid,
            TwilioChatContracts.API.V2.Services.Request.Update(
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
                notificationsNewMessageSound: notificationsNewMessageSound,
                notificationsNewMessageBadgeCountEnabled: notificationsNewMessageBadgeCountEnabled,
                notificationsAddedToChannelEnabled: notificationsAddedToChannelEnabled,
                notificationsAddedToChannelTemplate: notificationsAddedToChannelTemplate,
                notificationsAddedToChannelSound: notificationsAddedToChannelSound,
                notificationsRemovedFromChannelEnabled: notificationsRemovedFromChannelEnabled,
                notificationsRemovedFromChannelTemplate: notificationsRemovedFromChannelTemplate,
                notificationsRemovedFromChannelSound: notificationsRemovedFromChannelSound,
                notificationsInvitedToChannelEnabled: notificationsInvitedToChannelEnabled,
                notificationsInvitedToChannelTemplate: notificationsInvitedToChannelTemplate,
                notificationsInvitedToChannelSound: notificationsInvitedToChannelSound,
                preWebhookUrl: preWebhookUrl,
                postWebhookUrl: postWebhookUrl,
                webhookMethod: webhookMethod,
                webhookFilters: webhookFilters,
                limitsChannelMembers: limitsChannelMembers,
                limitsUserChannels: limitsUserChannels,
                mediaCompatibilityMessage: mediaCompatibilityMessage,
                preWebhookRetryCount: preWebhookRetryCount,
                postWebhookRetryCount: postWebhookRetryCount,
                notificationsLogEnabled: notificationsLogEnabled
            )
        )
    }

    public func delete() async throws(Twilio.Chat.Failure) { try await self.contract.v2.services.delete(serviceSid: self.serviceSid) }
}
