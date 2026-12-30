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

extension TwilioIPMessagingContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            var channels: TwilioIPMessagingContracts.API.V1.Services.Channels { get }
            var roles: TwilioIPMessagingContracts.API.V1.Services.Roles { get }
            var users: TwilioIPMessagingContracts.API.V1.Services.Users { get }
            func list(_ query: TwilioIPMessagingContracts.API.V1.Services.Request.ListQuery) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V1.Services.Reply.List
            func create(_ request: TwilioIPMessagingContracts.API.V1.Services.Request.Create) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1Service
            func get(serviceSid: String) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1Service
            func update(serviceSid: String, _ request: TwilioIPMessagingContracts.API.V1.Services.Request.Update) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1Service
            func delete(serviceSid: String) async throws(Twilio.IP.Messaging.Failure)
        }
    }
}

extension TwilioIPMessagingContracts.API.V1.Services: HTTP.Interface {}

extension TwilioIPMessagingContracts.API.V1.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        HTTP.Query.form(TwilioIPMessagingContracts.API.V1.Services.Request.ListQuery.self)
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        HTTP.Body.form(TwilioIPMessagingContracts.API.V1.Services.Request.Create.self)
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        HTTP.Body.form(TwilioIPMessagingContracts.API.V1.Services.Request.Update.self)
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
    }
}

extension TwilioIPMessagingContracts.API.V1.Services {
    public enum Request {}
}

extension TwilioIPMessagingContracts.API.V1.Services.Request {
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

extension TwilioIPMessagingContracts.API.V1.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String

        public init(friendlyName: String) {
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request {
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
        @Named("Notifications.AddedToChannel.Enabled")
        public var notificationsAddedToChannelEnabled: Bool?
        @Named("Notifications.AddedToChannel.Template")
        public var notificationsAddedToChannelTemplate: String?
        @Named("Notifications.RemovedFromChannel.Enabled")
        public var notificationsRemovedFromChannelEnabled: Bool?
        @Named("Notifications.RemovedFromChannel.Template")
        public var notificationsRemovedFromChannelTemplate: String?
        @Named("Notifications.InvitedToChannel.Enabled")
        public var notificationsInvitedToChannelEnabled: Bool?
        @Named("Notifications.InvitedToChannel.Template")
        public var notificationsInvitedToChannelTemplate: String?
        @Named("PreWebhookUrl")
        public var preWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("PostWebhookUrl")
        public var postWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("WebhookMethod")
        public var webhookMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhookMethod?
        @Named("WebhookFilters")
        public var webhookFilters: [String]?
        @Named("Webhooks.OnMessageSend.Url")
        public var webhooksOnMessageSendUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Webhooks.OnMessageSend.Method")
        public var webhooksOnMessageSendMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMessageSendMethod?
        @Named("Webhooks.OnMessageUpdate.Url")
        public var webhooksOnMessageUpdateUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Webhooks.OnMessageUpdate.Method")
        public var webhooksOnMessageUpdateMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMessageUpdateMethod?
        @Named("Webhooks.OnMessageRemove.Url")
        public var webhooksOnMessageRemoveUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Webhooks.OnMessageRemove.Method")
        public var webhooksOnMessageRemoveMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMessageRemoveMethod?
        @Named("Webhooks.OnChannelAdd.Url")
        public var webhooksOnChannelAddUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Webhooks.OnChannelAdd.Method")
        public var webhooksOnChannelAddMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnChannelAddMethod?
        @Named("Webhooks.OnChannelDestroy.Url")
        public var webhooksOnChannelDestroyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Webhooks.OnChannelDestroy.Method")
        public var webhooksOnChannelDestroyMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnChannelDestroyMethod?
        @Named("Webhooks.OnChannelUpdate.Url")
        public var webhooksOnChannelUpdateUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Webhooks.OnChannelUpdate.Method")
        public var webhooksOnChannelUpdateMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnChannelUpdateMethod?
        @Named("Webhooks.OnMemberAdd.Url")
        public var webhooksOnMemberAddUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Webhooks.OnMemberAdd.Method")
        public var webhooksOnMemberAddMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMemberAddMethod?
        @Named("Webhooks.OnMemberRemove.Url")
        public var webhooksOnMemberRemoveUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Webhooks.OnMemberRemove.Method")
        public var webhooksOnMemberRemoveMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMemberRemoveMethod?
        @Named("Webhooks.OnMessageSent.Url")
        public var webhooksOnMessageSentUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Webhooks.OnMessageSent.Method")
        public var webhooksOnMessageSentMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMessageSentMethod?
        @Named("Webhooks.OnMessageUpdated.Url")
        public var webhooksOnMessageUpdatedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Webhooks.OnMessageUpdated.Method")
        public var webhooksOnMessageUpdatedMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMessageUpdatedMethod?
        @Named("Webhooks.OnMessageRemoved.Url")
        public var webhooksOnMessageRemovedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Webhooks.OnMessageRemoved.Method")
        public var webhooksOnMessageRemovedMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMessageRemovedMethod?
        @Named("Webhooks.OnChannelAdded.Url")
        public var webhooksOnChannelAddedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Webhooks.OnChannelAdded.Method")
        public var webhooksOnChannelAddedMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnChannelAddedMethod?
        @Named("Webhooks.OnChannelDestroyed.Url")
        public var webhooksOnChannelDestroyedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Webhooks.OnChannelDestroyed.Method")
        public var webhooksOnChannelDestroyedMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnChannelDestroyedMethod?
        @Named("Webhooks.OnChannelUpdated.Url")
        public var webhooksOnChannelUpdatedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Webhooks.OnChannelUpdated.Method")
        public var webhooksOnChannelUpdatedMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnChannelUpdatedMethod?
        @Named("Webhooks.OnMemberAdded.Url")
        public var webhooksOnMemberAddedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Webhooks.OnMemberAdded.Method")
        public var webhooksOnMemberAddedMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMemberAddedMethod?
        @Named("Webhooks.OnMemberRemoved.Url")
        public var webhooksOnMemberRemovedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Webhooks.OnMemberRemoved.Method")
        public var webhooksOnMemberRemovedMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMemberRemovedMethod?
        @Named("Limits.ChannelMembers")
        public var limitsChannelMembers: Int64?
        @Named("Limits.UserChannels")
        public var limitsUserChannels: Int64?

        @inline(never)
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
            notificationsAddedToChannelEnabled: Bool? = nil,
            notificationsAddedToChannelTemplate: String? = nil,
            notificationsRemovedFromChannelEnabled: Bool? = nil,
            notificationsRemovedFromChannelTemplate: String? = nil,
            notificationsInvitedToChannelEnabled: Bool? = nil,
            notificationsInvitedToChannelTemplate: String? = nil,
            preWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            postWebhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhookMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhookMethod? = nil,
            webhookFilters: [String]? = nil,
            webhooksOnMessageSendUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhooksOnMessageSendMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMessageSendMethod? = nil,
            webhooksOnMessageUpdateUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhooksOnMessageUpdateMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMessageUpdateMethod? = nil,
            webhooksOnMessageRemoveUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhooksOnMessageRemoveMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMessageRemoveMethod? = nil,
            webhooksOnChannelAddUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhooksOnChannelAddMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnChannelAddMethod? = nil,
            webhooksOnChannelDestroyUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhooksOnChannelDestroyMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnChannelDestroyMethod? = nil,
            webhooksOnChannelUpdateUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhooksOnChannelUpdateMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnChannelUpdateMethod? = nil,
            webhooksOnMemberAddUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhooksOnMemberAddMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMemberAddMethod? = nil,
            webhooksOnMemberRemoveUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhooksOnMemberRemoveMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMemberRemoveMethod? = nil,
            webhooksOnMessageSentUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhooksOnMessageSentMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMessageSentMethod? = nil,
            webhooksOnMessageUpdatedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhooksOnMessageUpdatedMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMessageUpdatedMethod? = nil,
            webhooksOnMessageRemovedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhooksOnMessageRemovedMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMessageRemovedMethod? = nil,
            webhooksOnChannelAddedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhooksOnChannelAddedMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnChannelAddedMethod? = nil,
            webhooksOnChannelDestroyedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhooksOnChannelDestroyedMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnChannelDestroyedMethod? = nil,
            webhooksOnChannelUpdatedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhooksOnChannelUpdatedMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnChannelUpdatedMethod? = nil,
            webhooksOnMemberAddedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhooksOnMemberAddedMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMemberAddedMethod? = nil,
            webhooksOnMemberRemovedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhooksOnMemberRemovedMethod: TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMemberRemovedMethod? = nil,
            limitsChannelMembers: Int64? = nil,
            limitsUserChannels: Int64? = nil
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
            self.notificationsAddedToChannelEnabled = notificationsAddedToChannelEnabled
            self.notificationsAddedToChannelTemplate = notificationsAddedToChannelTemplate
            self.notificationsRemovedFromChannelEnabled = notificationsRemovedFromChannelEnabled
            self.notificationsRemovedFromChannelTemplate = notificationsRemovedFromChannelTemplate
            self.notificationsInvitedToChannelEnabled = notificationsInvitedToChannelEnabled
            self.notificationsInvitedToChannelTemplate = notificationsInvitedToChannelTemplate
            self.preWebhookUrl = preWebhookUrl
            self.postWebhookUrl = postWebhookUrl
            self.webhookMethod = webhookMethod
            self.webhookFilters = webhookFilters
            self.webhooksOnMessageSendUrl = webhooksOnMessageSendUrl
            self.webhooksOnMessageSendMethod = webhooksOnMessageSendMethod
            self.webhooksOnMessageUpdateUrl = webhooksOnMessageUpdateUrl
            self.webhooksOnMessageUpdateMethod = webhooksOnMessageUpdateMethod
            self.webhooksOnMessageRemoveUrl = webhooksOnMessageRemoveUrl
            self.webhooksOnMessageRemoveMethod = webhooksOnMessageRemoveMethod
            self.webhooksOnChannelAddUrl = webhooksOnChannelAddUrl
            self.webhooksOnChannelAddMethod = webhooksOnChannelAddMethod
            self.webhooksOnChannelDestroyUrl = webhooksOnChannelDestroyUrl
            self.webhooksOnChannelDestroyMethod = webhooksOnChannelDestroyMethod
            self.webhooksOnChannelUpdateUrl = webhooksOnChannelUpdateUrl
            self.webhooksOnChannelUpdateMethod = webhooksOnChannelUpdateMethod
            self.webhooksOnMemberAddUrl = webhooksOnMemberAddUrl
            self.webhooksOnMemberAddMethod = webhooksOnMemberAddMethod
            self.webhooksOnMemberRemoveUrl = webhooksOnMemberRemoveUrl
            self.webhooksOnMemberRemoveMethod = webhooksOnMemberRemoveMethod
            self.webhooksOnMessageSentUrl = webhooksOnMessageSentUrl
            self.webhooksOnMessageSentMethod = webhooksOnMessageSentMethod
            self.webhooksOnMessageUpdatedUrl = webhooksOnMessageUpdatedUrl
            self.webhooksOnMessageUpdatedMethod = webhooksOnMessageUpdatedMethod
            self.webhooksOnMessageRemovedUrl = webhooksOnMessageRemovedUrl
            self.webhooksOnMessageRemovedMethod = webhooksOnMessageRemovedMethod
            self.webhooksOnChannelAddedUrl = webhooksOnChannelAddedUrl
            self.webhooksOnChannelAddedMethod = webhooksOnChannelAddedMethod
            self.webhooksOnChannelDestroyedUrl = webhooksOnChannelDestroyedUrl
            self.webhooksOnChannelDestroyedMethod = webhooksOnChannelDestroyedMethod
            self.webhooksOnChannelUpdatedUrl = webhooksOnChannelUpdatedUrl
            self.webhooksOnChannelUpdatedMethod = webhooksOnChannelUpdatedMethod
            self.webhooksOnMemberAddedUrl = webhooksOnMemberAddedUrl
            self.webhooksOnMemberAddedMethod = webhooksOnMemberAddedMethod
            self.webhooksOnMemberRemovedUrl = webhooksOnMemberRemovedUrl
            self.webhooksOnMemberRemovedMethod = webhooksOnMemberRemovedMethod
            self.limitsChannelMembers = limitsChannelMembers
            self.limitsUserChannels = limitsUserChannels
        }
    }
}

extension TwilioIPMessagingContracts.API.V1.Services {
    public enum Reply {}
}

extension TwilioIPMessagingContracts.API.V1.Services.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var services: [Twilio.IP.Messaging.V1Service]?
        public var meta: TwilioIPMessagingContracts.API.V1.Services.Reply.List.Meta?

        public init(services: [Twilio.IP.Messaging.V1Service]? = nil, meta: TwilioIPMessagingContracts.API.V1.Services.Reply.List.Meta? = nil) {
            self.services = services
            self.meta = meta
        }
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Reply.List {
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

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhookMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMessageSendMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMessageUpdateMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMessageRemoveMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnChannelAddMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnChannelDestroyMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnChannelUpdateMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMemberAddMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMemberRemoveMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMessageSentMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMessageUpdatedMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMessageRemovedMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnChannelAddedMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnChannelDestroyedMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnChannelUpdatedMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMemberAddedMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update.WebhooksOnMemberRemovedMethod {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update {
    public enum WebhookMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update {
    public enum WebhooksOnMessageSendMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update {
    public enum WebhooksOnMessageUpdateMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update {
    public enum WebhooksOnMessageRemoveMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update {
    public enum WebhooksOnChannelAddMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update {
    public enum WebhooksOnChannelDestroyMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update {
    public enum WebhooksOnChannelUpdateMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update {
    public enum WebhooksOnMemberAddMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update {
    public enum WebhooksOnMemberRemoveMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update {
    public enum WebhooksOnMessageSentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update {
    public enum WebhooksOnMessageUpdatedMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update {
    public enum WebhooksOnMessageRemovedMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update {
    public enum WebhooksOnChannelAddedMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update {
    public enum WebhooksOnChannelDestroyedMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update {
    public enum WebhooksOnChannelUpdatedMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update {
    public enum WebhooksOnMemberAddedMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Request.Update {
    public enum WebhooksOnMemberRemovedMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
