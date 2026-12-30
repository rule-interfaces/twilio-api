public import Twilio_API_Notify_Types

extension Twilio.Notify.Path.V1 {
    public struct Service: Sendable {
        package let contract: TwilioNotifyContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Notify.Path.V1 {
    public func service(_ serviceSid: String) -> Twilio.Notify.Path.V1.Service { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Notify.Path.V1.Service {
    public func createNotification(
        body: String? = nil,
        priority: TwilioNotifyContracts.API.V1.Services.Request.CreateNotification.Priority? = nil,
        ttl: Int64? = nil,
        title: String? = nil,
        sound: String? = nil,
        action: String? = nil,
        data: [String: String]? = nil,
        apn: [String: String]? = nil,
        gcm: [String: String]? = nil,
        sms: [String: String]? = nil,
        facebookMessenger: [String: String]? = nil,
        fcm: [String: String]? = nil,
        segment: [String]? = nil,
        alexa: [String: String]? = nil,
        toBinding: [String]? = nil,
        deliveryCallbackUrl: String? = nil,
        identity: [String]? = nil,
        tag: [String]? = nil
    ) async throws(Twilio.Notify.Failure) -> Twilio.Notify.ServiceNotification {
        try await self.contract.v1.services.createNotification(
            serviceSid: self.serviceSid,
            TwilioNotifyContracts.API.V1.Services.Request.CreateNotification(
                body: body,
                priority: priority,
                ttl: ttl,
                title: title,
                sound: sound,
                action: action,
                data: data,
                apn: apn,
                gcm: gcm,
                sms: sms,
                facebookMessenger: facebookMessenger,
                fcm: fcm,
                segment: segment,
                alexa: alexa,
                toBinding: toBinding,
                deliveryCallbackUrl: deliveryCallbackUrl,
                identity: identity,
                tag: tag
            )
        )
    }

    public func get() async throws(Twilio.Notify.Failure) -> Twilio.Notify.Service { try await self.contract.v1.services.get(serviceSid: self.serviceSid) }

    public func update(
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
        try await self.contract.v1.services.update(
            serviceSid: self.serviceSid,
            TwilioNotifyContracts.API.V1.Services.Request.Update(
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

    public func delete() async throws(Twilio.Notify.Failure) { try await self.contract.v1.services.delete(serviceSid: self.serviceSid) }
}
