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

extension TwilioSyncContracts.API.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lists: Lists.Interface, Sendable {
        public protocol Interface {
            var items: TwilioSyncContracts.API.V1.Services.Lists.Items { get }
            var permissions: TwilioSyncContracts.API.V1.Services.Lists.Permissions { get }
            func list(
                serviceSid: String,
                _ query: TwilioSyncContracts.API.V1.Services.Lists.Request.ListQuery
            ) async throws(Twilio.Sync.Failure) -> TwilioSyncContracts.API.V1.Services.Lists.Reply.List
            func create(serviceSid: String, _ request: TwilioSyncContracts.API.V1.Services.Lists.Request.Create) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncList
            func get(serviceSid: String, listSid: String) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncList
            func update(serviceSid: String, listSid: String, _ request: TwilioSyncContracts.API.V1.Services.Lists.Request.Update) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncList
            func delete(serviceSid: String, listSid: String) async throws(Twilio.Sync.Failure)
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists: HTTP.Interface {}

extension TwilioSyncContracts.API.V1.Services.Lists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Lists"
        HTTP.Query.form(TwilioSyncContracts.API.V1.Services.Lists.Request.ListQuery.self)
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Lists"
        HTTP.Body.form(TwilioSyncContracts.API.V1.Services.Lists.Request.Create.self)
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Lists"
        \.listSid
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Lists"
        \.listSid
        HTTP.Body.form(TwilioSyncContracts.API.V1.Services.Lists.Request.Update.self)
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "Lists"
        \.listSid
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists {
    public enum Request {}
}

extension TwilioSyncContracts.API.V1.Services.Lists.Request {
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

extension TwilioSyncContracts.API.V1.Services.Lists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("Ttl")
        public var ttl: Int64?
        @Named("CollectionTtl")
        public var collectionTtl: Int64?

        public init(uniqueName: String? = nil, ttl: Int64? = nil, collectionTtl: Int64? = nil) {
            self.uniqueName = uniqueName
            self.ttl = ttl
            self.collectionTtl = collectionTtl
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Ttl")
        public var ttl: Int64?
        @Named("CollectionTtl")
        public var collectionTtl: Int64?

        public init(ttl: Int64? = nil, collectionTtl: Int64? = nil) {
            self.ttl = ttl
            self.collectionTtl = collectionTtl
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists {
    public enum Reply {}
}

extension TwilioSyncContracts.API.V1.Services.Lists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var lists: [Twilio.Sync.ServiceSyncList]?
        public var meta: TwilioSyncContracts.API.V1.Services.Lists.Reply.List.Meta?

        public init(lists: [Twilio.Sync.ServiceSyncList]? = nil, meta: TwilioSyncContracts.API.V1.Services.Lists.Reply.List.Meta? = nil) {
            self.lists = lists
            self.meta = meta
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Reply.List {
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
