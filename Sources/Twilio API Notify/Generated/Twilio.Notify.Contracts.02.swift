public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Notify_Types

extension TwilioNotifyContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            var bindings: TwilioNotifyContracts.API.V1.Services.Bindings { get }
            func createNotification(
                serviceSid: String,
                _ request: TwilioNotifyContracts.API.V1.Services.Request.CreateNotification
            ) async throws(Twilio.Notify.Failure) -> Twilio.Notify.ServiceNotification
            func list(_ query: TwilioNotifyContracts.API.V1.Services.Request.ListQuery) async throws(Twilio.Notify.Failure) -> TwilioNotifyContracts.API.V1.Services.Reply.List
            func create(_ request: TwilioNotifyContracts.API.V1.Services.Request.Create) async throws(Twilio.Notify.Failure) -> Twilio.Notify.Service
            func get(serviceSid: String) async throws(Twilio.Notify.Failure) -> Twilio.Notify.Service
            func update(serviceSid: String, _ request: TwilioNotifyContracts.API.V1.Services.Request.Update) async throws(Twilio.Notify.Failure) -> Twilio.Notify.Service
            func delete(serviceSid: String) async throws(Twilio.Notify.Failure)
        }
    }
}

extension TwilioNotifyContracts.API.V1.Services: HTTP.Interface {}

extension TwilioNotifyContracts.API.V1.Services.CreateNotification: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Notifications"
        HTTP.Body.form(TwilioNotifyContracts.API.V1.Services.Request.CreateNotification.self)
    }
}

extension TwilioNotifyContracts.API.V1.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        HTTP.Query.form(TwilioNotifyContracts.API.V1.Services.Request.ListQuery.self)
    }
}

extension TwilioNotifyContracts.API.V1.Services.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        HTTP.Body.form(TwilioNotifyContracts.API.V1.Services.Request.Create.self)
    }
}

extension TwilioNotifyContracts.API.V1.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
    }
}

extension TwilioNotifyContracts.API.V1.Services.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        HTTP.Body.form(TwilioNotifyContracts.API.V1.Services.Request.Update.self)
    }
}

extension TwilioNotifyContracts.API.V1.Services.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
    }
}

extension TwilioNotifyContracts.API.V1.Services {
    public enum Request {}
}

extension TwilioNotifyContracts.API.V1.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateNotification: Hashable, Sendable, Form.Coded {
        @Named("Body")
        public var body: String?
        @Named("Priority")
        public var priority: TwilioNotifyContracts.API.V1.Services.Request.CreateNotification.Priority?
        @Named("Ttl")
        public var ttl: Int64?
        @Named("Title")
        public var title: String?
        @Named("Sound")
        public var sound: String?
        @Named("Action")
        public var action: String?
        @Named("Data")
        public var data: [String: String]?
        @Named("Apn")
        public var apn: [String: String]?
        @Named("Gcm")
        public var gcm: [String: String]?
        @Named("Sms")
        public var sms: [String: String]?
        @Named("FacebookMessenger")
        public var facebookMessenger: [String: String]?
        @Named("Fcm")
        public var fcm: [String: String]?
        @Named("Segment")
        public var segment: [String]?
        @Named("Alexa")
        public var alexa: [String: String]?
        @Named("ToBinding")
        public var toBinding: [String]?
        @Named("DeliveryCallbackUrl")
        public var deliveryCallbackUrl: String?
        @Named("Identity")
        public var identity: [String]?
        @Named("Tag")
        public var tag: [String]?

        public init(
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
        ) {
            self.body = body
            self.priority = priority
            self.ttl = ttl
            self.title = title
            self.sound = sound
            self.action = action
            self.data = data
            self.apn = apn
            self.gcm = gcm
            self.sms = sms
            self.facebookMessenger = facebookMessenger
            self.fcm = fcm
            self.segment = segment
            self.alexa = alexa
            self.toBinding = toBinding
            self.deliveryCallbackUrl = deliveryCallbackUrl
            self.identity = identity
            self.tag = tag
        }
    }
}

extension TwilioNotifyContracts.API.V1.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(friendlyName: String? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.friendlyName = friendlyName
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioNotifyContracts.API.V1.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("ApnCredentialSid")
        public var apnCredentialSid: String?
        @Named("GcmCredentialSid")
        public var gcmCredentialSid: String?
        @Named("MessagingServiceSid")
        public var messagingServiceSid: String?
        @Named("FacebookMessengerPageId")
        public var facebookMessengerPageId: String?
        @Named("DefaultApnNotificationProtocolVersion")
        public var defaultApnNotificationProtocolVersion: String?
        @Named("DefaultGcmNotificationProtocolVersion")
        public var defaultGcmNotificationProtocolVersion: String?
        @Named("FcmCredentialSid")
        public var fcmCredentialSid: String?
        @Named("DefaultFcmNotificationProtocolVersion")
        public var defaultFcmNotificationProtocolVersion: String?
        @Named("LogEnabled")
        public var logEnabled: Bool?
        @Named("AlexaSkillId")
        public var alexaSkillId: String?
        @Named("DefaultAlexaNotificationProtocolVersion")
        public var defaultAlexaNotificationProtocolVersion: String?
        @Named("DeliveryCallbackUrl")
        public var deliveryCallbackUrl: String?
        @Named("DeliveryCallbackEnabled")
        public var deliveryCallbackEnabled: Bool?

        public init(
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
        ) {
            self.friendlyName = friendlyName
            self.apnCredentialSid = apnCredentialSid
            self.gcmCredentialSid = gcmCredentialSid
            self.messagingServiceSid = messagingServiceSid
            self.facebookMessengerPageId = facebookMessengerPageId
            self.defaultApnNotificationProtocolVersion = defaultApnNotificationProtocolVersion
            self.defaultGcmNotificationProtocolVersion = defaultGcmNotificationProtocolVersion
            self.fcmCredentialSid = fcmCredentialSid
            self.defaultFcmNotificationProtocolVersion = defaultFcmNotificationProtocolVersion
            self.logEnabled = logEnabled
            self.alexaSkillId = alexaSkillId
            self.defaultAlexaNotificationProtocolVersion = defaultAlexaNotificationProtocolVersion
            self.deliveryCallbackUrl = deliveryCallbackUrl
            self.deliveryCallbackEnabled = deliveryCallbackEnabled
        }
    }
}

extension TwilioNotifyContracts.API.V1.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("ApnCredentialSid")
        public var apnCredentialSid: String?
        @Named("GcmCredentialSid")
        public var gcmCredentialSid: String?
        @Named("MessagingServiceSid")
        public var messagingServiceSid: String?
        @Named("FacebookMessengerPageId")
        public var facebookMessengerPageId: String?
        @Named("DefaultApnNotificationProtocolVersion")
        public var defaultApnNotificationProtocolVersion: String?
        @Named("DefaultGcmNotificationProtocolVersion")
        public var defaultGcmNotificationProtocolVersion: String?
        @Named("FcmCredentialSid")
        public var fcmCredentialSid: String?
        @Named("DefaultFcmNotificationProtocolVersion")
        public var defaultFcmNotificationProtocolVersion: String?
        @Named("LogEnabled")
        public var logEnabled: Bool?
        @Named("AlexaSkillId")
        public var alexaSkillId: String?
        @Named("DefaultAlexaNotificationProtocolVersion")
        public var defaultAlexaNotificationProtocolVersion: String?
        @Named("DeliveryCallbackUrl")
        public var deliveryCallbackUrl: String?
        @Named("DeliveryCallbackEnabled")
        public var deliveryCallbackEnabled: Bool?

        public init(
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
        ) {
            self.friendlyName = friendlyName
            self.apnCredentialSid = apnCredentialSid
            self.gcmCredentialSid = gcmCredentialSid
            self.messagingServiceSid = messagingServiceSid
            self.facebookMessengerPageId = facebookMessengerPageId
            self.defaultApnNotificationProtocolVersion = defaultApnNotificationProtocolVersion
            self.defaultGcmNotificationProtocolVersion = defaultGcmNotificationProtocolVersion
            self.fcmCredentialSid = fcmCredentialSid
            self.defaultFcmNotificationProtocolVersion = defaultFcmNotificationProtocolVersion
            self.logEnabled = logEnabled
            self.alexaSkillId = alexaSkillId
            self.defaultAlexaNotificationProtocolVersion = defaultAlexaNotificationProtocolVersion
            self.deliveryCallbackUrl = deliveryCallbackUrl
            self.deliveryCallbackEnabled = deliveryCallbackEnabled
        }
    }
}

extension TwilioNotifyContracts.API.V1.Services {
    public enum Reply {}
}

extension TwilioNotifyContracts.API.V1.Services.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var services: [Twilio.Notify.Service]?
        public var meta: TwilioNotifyContracts.API.V1.Services.Reply.List.Meta?

        public init(services: [Twilio.Notify.Service]? = nil, meta: TwilioNotifyContracts.API.V1.Services.Reply.List.Meta? = nil) {
            self.services = services
            self.meta = meta
        }
    }
}

extension TwilioNotifyContracts.API.V1.Services.Request.CreateNotification.Priority {
    public var description: String { rawValue }
}

extension TwilioNotifyContracts.API.V1.Services.Request.CreateNotification {
    public enum Priority: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case high
        case low
    }
}

extension TwilioNotifyContracts.API.V1.Services.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var key: String?
        public var nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var page: Int64?
        public var pageSize: Int64?
        public var previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            key: String? = nil,
            nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.firstPageUrl = firstPageUrl
            self.key = key
            self.nextPageUrl = nextPageUrl
            self.page = page
            self.pageSize = pageSize
            self.previousPageUrl = previousPageUrl
            self.url = url
        }
    }
}
