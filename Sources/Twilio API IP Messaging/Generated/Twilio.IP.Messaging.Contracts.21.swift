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
public import Twilio_API_IP_Messaging_Types

extension TwilioIPMessagingContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            var bindings: TwilioIPMessagingContracts.API.V2.Services.Bindings { get }
            var channels: TwilioIPMessagingContracts.API.V2.Services.Channels { get }
            var roles: TwilioIPMessagingContracts.API.V2.Services.Roles { get }
            var users: TwilioIPMessagingContracts.API.V2.Services.Users { get }
            func list(_ query: TwilioIPMessagingContracts.API.V2.Services.Request.ListQuery) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V2.Services.Reply.List
            func create(_ request: TwilioIPMessagingContracts.API.V2.Services.Request.Create) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2Service
            func get(serviceSid: String) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2Service
            func update(serviceSid: String, _ request: TwilioIPMessagingContracts.API.V2.Services.Request.Update) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2Service
            func delete(serviceSid: String) async throws(Twilio.IP.Messaging.Failure)
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services: HTTP.Interface {}

extension TwilioIPMessagingContracts.API.V2.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        HTTP.Query.form(TwilioIPMessagingContracts.API.V2.Services.Request.ListQuery.self)
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        HTTP.Body.form(TwilioIPMessagingContracts.API.V2.Services.Request.Create.self)
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        HTTP.Body.form(TwilioIPMessagingContracts.API.V2.Services.Request.Update.self)
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Services"
        \.serviceSid
    }
}

extension TwilioIPMessagingContracts.API.V2.Services {
    public enum Request {}
}

extension TwilioIPMessagingContracts.API.V2.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String

        public init(friendlyName: String) {
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("DefaultServiceRoleSid")
        public var defaultServiceRoleSid: String?
        @Named("DefaultChannelRoleSid")
        public var defaultChannelRoleSid: String?
        @Named("DefaultChannelCreatorRoleSid")
        public var defaultChannelCreatorRoleSid: String?
        @Named("ReadStatusEnabled")
        public var readStatusEnabled: Bool?
        @Named("ReachabilityEnabled")
        public var reachabilityEnabled: Bool?
        @Named("TypingIndicatorTimeout")
        public var typingIndicatorTimeout: Int64?
        @Named("ConsumptionReportInterval")
        public var consumptionReportInterval: Int64?
        @Named("Notifications.NewMessage.Enabled")
        public var notificationsNewMessageEnabled: Bool?
        @Named("Notifications.NewMessage.Template")
        public var notificationsNewMessageTemplate: String?
        @Named("Notifications.NewMessage.Sound")
        public var notificationsNewMessageSound: String?
        @Named("Notifications.NewMessage.BadgeCountEnabled")
        public var notificationsNewMessageBadgeCountEnabled: Bool?
        @Named("Notifications.AddedToChannel.Enabled")
        public var notificationsAddedToChannelEnabled: Bool?
        @Named("Notifications.AddedToChannel.Template")
        public var notificationsAddedToChannelTemplate: String?
        @Named("Notifications.AddedToChannel.Sound")
        public var notificationsAddedToChannelSound: String?
        @Named("Notifications.RemovedFromChannel.Enabled")
        public var notificationsRemovedFromChannelEnabled: Bool?
        @Named("Notifications.RemovedFromChannel.Template")
        public var notificationsRemovedFromChannelTemplate: String?
        @Named("Notifications.RemovedFromChannel.Sound")
        public var notificationsRemovedFromChannelSound: String?
        @Named("Notifications.InvitedToChannel.Enabled")
        public var notificationsInvitedToChannelEnabled: Bool?
        @Named("Notifications.InvitedToChannel.Template")
        public var notificationsInvitedToChannelTemplate: String?
        @Named("Notifications.InvitedToChannel.Sound")
        public var notificationsInvitedToChannelSound: String?
        @Named("PreWebhookUrl")
        public var preWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("PostWebhookUrl")
        public var postWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("WebhookMethod")
        public var webhookMethod: TwilioIPMessagingContracts.API.V2.Services.Request.Update.WebhookMethod?
        @Named("WebhookFilters")
        public var webhookFilters: [String]?
        @Named("Limits.ChannelMembers")
        public var limitsChannelMembers: Int64?
        @Named("Limits.UserChannels")
        public var limitsUserChannels: Int64?
        @Named("Media.CompatibilityMessage")
        public var mediaCompatibilityMessage: String?
        @Named("PreWebhookRetryCount")
        public var preWebhookRetryCount: Int64?
        @Named("PostWebhookRetryCount")
        public var postWebhookRetryCount: Int64?
        @Named("Notifications.LogEnabled")
        public var notificationsLogEnabled: Bool?

        public init(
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
            webhookMethod: TwilioIPMessagingContracts.API.V2.Services.Request.Update.WebhookMethod? = nil,
            webhookFilters: [String]? = nil,
            limitsChannelMembers: Int64? = nil,
            limitsUserChannels: Int64? = nil,
            mediaCompatibilityMessage: String? = nil,
            preWebhookRetryCount: Int64? = nil,
            postWebhookRetryCount: Int64? = nil,
            notificationsLogEnabled: Bool? = nil
        ) {
            self.friendlyName = friendlyName
            self.defaultServiceRoleSid = defaultServiceRoleSid
            self.defaultChannelRoleSid = defaultChannelRoleSid
            self.defaultChannelCreatorRoleSid = defaultChannelCreatorRoleSid
            self.readStatusEnabled = readStatusEnabled
            self.reachabilityEnabled = reachabilityEnabled
            self.typingIndicatorTimeout = typingIndicatorTimeout
            self.consumptionReportInterval = consumptionReportInterval
            self.notificationsNewMessageEnabled = notificationsNewMessageEnabled
            self.notificationsNewMessageTemplate = notificationsNewMessageTemplate
            self.notificationsNewMessageSound = notificationsNewMessageSound
            self.notificationsNewMessageBadgeCountEnabled = notificationsNewMessageBadgeCountEnabled
            self.notificationsAddedToChannelEnabled = notificationsAddedToChannelEnabled
            self.notificationsAddedToChannelTemplate = notificationsAddedToChannelTemplate
            self.notificationsAddedToChannelSound = notificationsAddedToChannelSound
            self.notificationsRemovedFromChannelEnabled = notificationsRemovedFromChannelEnabled
            self.notificationsRemovedFromChannelTemplate = notificationsRemovedFromChannelTemplate
            self.notificationsRemovedFromChannelSound = notificationsRemovedFromChannelSound
            self.notificationsInvitedToChannelEnabled = notificationsInvitedToChannelEnabled
            self.notificationsInvitedToChannelTemplate = notificationsInvitedToChannelTemplate
            self.notificationsInvitedToChannelSound = notificationsInvitedToChannelSound
            self.preWebhookUrl = preWebhookUrl
            self.postWebhookUrl = postWebhookUrl
            self.webhookMethod = webhookMethod
            self.webhookFilters = webhookFilters
            self.limitsChannelMembers = limitsChannelMembers
            self.limitsUserChannels = limitsUserChannels
            self.mediaCompatibilityMessage = mediaCompatibilityMessage
            self.preWebhookRetryCount = preWebhookRetryCount
            self.postWebhookRetryCount = postWebhookRetryCount
            self.notificationsLogEnabled = notificationsLogEnabled
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services {
    public enum Reply {}
}

extension TwilioIPMessagingContracts.API.V2.Services.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var services: [Twilio.IP.Messaging.V2Service]?
        public var meta: TwilioIPMessagingContracts.API.V2.Services.Reply.List.Meta?

        public init(services: [Twilio.IP.Messaging.V2Service]? = nil, meta: TwilioIPMessagingContracts.API.V2.Services.Reply.List.Meta? = nil) {
            self.services = services
            self.meta = meta
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Reply.List {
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

extension TwilioIPMessagingContracts.API.V2.Services.Request.Update.WebhookMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V2.Services.Request.Update {
    public enum WebhookMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
