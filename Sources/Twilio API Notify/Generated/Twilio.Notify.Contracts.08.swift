public import Twilio_API_Notify_Types

extension Twilio.Notify.Path.V1 {
    public struct Services: Sendable {
        package let contract: TwilioNotifyContracts.API
    }
}

extension Twilio.Notify.Path.V1 {
    public var services: Twilio.Notify.Path.V1.Services { .init(contract: contract) }
}

extension Twilio.Notify.Path.V1.Services {
    public func list(
        friendlyName: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Notify.Failure) -> TwilioNotifyContracts.API.V1.Services.Reply.List {
        try await self.contract.v1.services.list(TwilioNotifyContracts.API.V1.Services.Request.ListQuery(friendlyName: friendlyName, pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        friendlyName: String? = nil,
        apnCredentialSid: String? = nil,
        gcmCredentialSid: String? = nil,
        messagingServiceSid: String? = nil,
        facebookMessengerPageId: String? = nil,
        defaultApnNotificationProtocolVersion: String? = nil,
        defaultGcmNotificationProtocolVersion: String? = nil,
        fcmCredentialSid: String? = nil,
        defaultFcmNotificationProtocolVersion: String? = nil,
        logEnabled: Bool? = nil,
        alexaSkillId: String? = nil,
        defaultAlexaNotificationProtocolVersion: String? = nil,
        deliveryCallbackUrl: String? = nil,
        deliveryCallbackEnabled: Bool? = nil
    ) async throws(Twilio.Notify.Failure) -> Twilio.Notify.Service {
        try await self.contract.v1.services.create(
            TwilioNotifyContracts.API.V1.Services.Request.Create(
                friendlyName: friendlyName,
                apnCredentialSid: apnCredentialSid,
                gcmCredentialSid: gcmCredentialSid,
                messagingServiceSid: messagingServiceSid,
                facebookMessengerPageId: facebookMessengerPageId,
                defaultApnNotificationProtocolVersion: defaultApnNotificationProtocolVersion,
                defaultGcmNotificationProtocolVersion: defaultGcmNotificationProtocolVersion,
                fcmCredentialSid: fcmCredentialSid,
                defaultFcmNotificationProtocolVersion: defaultFcmNotificationProtocolVersion,
                logEnabled: logEnabled,
                alexaSkillId: alexaSkillId,
                defaultAlexaNotificationProtocolVersion: defaultAlexaNotificationProtocolVersion,
                deliveryCallbackUrl: deliveryCallbackUrl,
                deliveryCallbackEnabled: deliveryCallbackEnabled
            )
        )
    }
}
