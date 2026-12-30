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
public import Twilio_API_Sync_Types

extension TwilioSyncContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            var documents: TwilioSyncContracts.API.V1.Services.Documents { get }
            var streams: TwilioSyncContracts.API.V1.Services.Streams { get }
            var lists: TwilioSyncContracts.API.V1.Services.Lists { get }
            var maps: TwilioSyncContracts.API.V1.Services.Maps { get }
            func list(_ query: TwilioSyncContracts.API.V1.Services.Request.ListQuery) async throws(Twilio.Sync.Failure) -> TwilioSyncContracts.API.V1.Services.Reply.List
            func create(_ request: TwilioSyncContracts.API.V1.Services.Request.Create) async throws(Twilio.Sync.Failure) -> Twilio.Sync.Service
            func get(serviceSid: String) async throws(Twilio.Sync.Failure) -> Twilio.Sync.Service
            func update(serviceSid: String, _ request: TwilioSyncContracts.API.V1.Services.Request.Update) async throws(Twilio.Sync.Failure) -> Twilio.Sync.Service
            func delete(serviceSid: String) async throws(Twilio.Sync.Failure)
        }
    }
}

extension TwilioSyncContracts.API.V1.Services: HTTP.Interface {}

extension TwilioSyncContracts.API.V1.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        HTTP.Query.form(TwilioSyncContracts.API.V1.Services.Request.ListQuery.self)
    }
}

extension TwilioSyncContracts.API.V1.Services.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        HTTP.Body.form(TwilioSyncContracts.API.V1.Services.Request.Create.self)
    }
}

extension TwilioSyncContracts.API.V1.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
    }
}

extension TwilioSyncContracts.API.V1.Services.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        HTTP.Body.form(TwilioSyncContracts.API.V1.Services.Request.Update.self)
    }
}

extension TwilioSyncContracts.API.V1.Services.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
    }
}

extension TwilioSyncContracts.API.V1.Services {
    public enum Request {}
}

extension TwilioSyncContracts.API.V1.Services.Request {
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

extension TwilioSyncContracts.API.V1.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("WebhookUrl")
        public var webhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("ReachabilityWebhooksEnabled")
        public var reachabilityWebhooksEnabled: Bool?
        @Named("AclEnabled")
        public var aclEnabled: Bool?
        @Named("ReachabilityDebouncingEnabled")
        public var reachabilityDebouncingEnabled: Bool?
        @Named("ReachabilityDebouncingWindow")
        public var reachabilityDebouncingWindow: Int64?
        @Named("WebhooksFromRestEnabled")
        public var webhooksFromRestEnabled: Bool?

        public init(
            friendlyName: String? = nil,
            webhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            reachabilityWebhooksEnabled: Bool? = nil,
            aclEnabled: Bool? = nil,
            reachabilityDebouncingEnabled: Bool? = nil,
            reachabilityDebouncingWindow: Int64? = nil,
            webhooksFromRestEnabled: Bool? = nil
        ) {
            self.friendlyName = friendlyName
            self.webhookUrl = webhookUrl
            self.reachabilityWebhooksEnabled = reachabilityWebhooksEnabled
            self.aclEnabled = aclEnabled
            self.reachabilityDebouncingEnabled = reachabilityDebouncingEnabled
            self.reachabilityDebouncingWindow = reachabilityDebouncingWindow
            self.webhooksFromRestEnabled = webhooksFromRestEnabled
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("WebhookUrl")
        public var webhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("ReachabilityWebhooksEnabled")
        public var reachabilityWebhooksEnabled: Bool?
        @Named("AclEnabled")
        public var aclEnabled: Bool?
        @Named("ReachabilityDebouncingEnabled")
        public var reachabilityDebouncingEnabled: Bool?
        @Named("ReachabilityDebouncingWindow")
        public var reachabilityDebouncingWindow: Int64?
        @Named("WebhooksFromRestEnabled")
        public var webhooksFromRestEnabled: Bool?

        public init(
            webhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            friendlyName: String? = nil,
            reachabilityWebhooksEnabled: Bool? = nil,
            aclEnabled: Bool? = nil,
            reachabilityDebouncingEnabled: Bool? = nil,
            reachabilityDebouncingWindow: Int64? = nil,
            webhooksFromRestEnabled: Bool? = nil
        ) {
            self.webhookUrl = webhookUrl
            self.friendlyName = friendlyName
            self.reachabilityWebhooksEnabled = reachabilityWebhooksEnabled
            self.aclEnabled = aclEnabled
            self.reachabilityDebouncingEnabled = reachabilityDebouncingEnabled
            self.reachabilityDebouncingWindow = reachabilityDebouncingWindow
            self.webhooksFromRestEnabled = webhooksFromRestEnabled
        }
    }
}

extension TwilioSyncContracts.API.V1.Services {
    public enum Reply {}
}

extension TwilioSyncContracts.API.V1.Services.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var services: [Twilio.Sync.Service]?
        public var meta: TwilioSyncContracts.API.V1.Services.Reply.List.Meta?

        public init(services: [Twilio.Sync.Service]? = nil, meta: TwilioSyncContracts.API.V1.Services.Reply.List.Meta? = nil) {
            self.services = services
            self.meta = meta
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Reply.List {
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
