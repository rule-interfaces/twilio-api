public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Notify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Service: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var apnCredentialSid: String?
        public var gcmCredentialSid: String?
        public var fcmCredentialSid: String?
        public var messagingServiceSid: String?
        public var facebookMessengerPageId: String?
        public var defaultApnNotificationProtocolVersion: String?
        public var defaultGcmNotificationProtocolVersion: String?
        public var defaultFcmNotificationProtocolVersion: String?
        public var logEnabled: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?
        public var alexaSkillId: String?
        public var defaultAlexaNotificationProtocolVersion: String?
        public var deliveryCallbackUrl: String?
        public var deliveryCallbackEnabled: Bool?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            apnCredentialSid: String? = nil,
            gcmCredentialSid: String? = nil,
            fcmCredentialSid: String? = nil,
            messagingServiceSid: String? = nil,
            facebookMessengerPageId: String? = nil,
            defaultApnNotificationProtocolVersion: String? = nil,
            defaultGcmNotificationProtocolVersion: String? = nil,
            defaultFcmNotificationProtocolVersion: String? = nil,
            logEnabled: Bool? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil,
            alexaSkillId: String? = nil,
            defaultAlexaNotificationProtocolVersion: String? = nil,
            deliveryCallbackUrl: String? = nil,
            deliveryCallbackEnabled: Bool? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.apnCredentialSid = apnCredentialSid
            self.gcmCredentialSid = gcmCredentialSid
            self.fcmCredentialSid = fcmCredentialSid
            self.messagingServiceSid = messagingServiceSid
            self.facebookMessengerPageId = facebookMessengerPageId
            self.defaultApnNotificationProtocolVersion = defaultApnNotificationProtocolVersion
            self.defaultGcmNotificationProtocolVersion = defaultGcmNotificationProtocolVersion
            self.defaultFcmNotificationProtocolVersion = defaultFcmNotificationProtocolVersion
            self.logEnabled = logEnabled
            self.url = url
            self.links = links
            self.alexaSkillId = alexaSkillId
            self.defaultAlexaNotificationProtocolVersion = defaultAlexaNotificationProtocolVersion
            self.deliveryCallbackUrl = deliveryCallbackUrl
            self.deliveryCallbackEnabled = deliveryCallbackEnabled
        }
    }
}
