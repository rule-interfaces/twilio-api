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
    public struct Maps: Maps.Interface, Sendable {
        public protocol Interface {
            var items: TwilioSyncContracts.API.V1.Services.Maps.Items { get }
            var permissions: TwilioSyncContracts.API.V1.Services.Maps.Permissions { get }
            func list(serviceSid: String, _ query: TwilioSyncContracts.API.V1.Services.Maps.Request.ListQuery) async throws(Twilio.Sync.Failure) -> TwilioSyncContracts.API.V1.Services.Maps.Reply.List
            func create(serviceSid: String, _ request: TwilioSyncContracts.API.V1.Services.Maps.Request.Create) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncMap
            func get(serviceSid: String, mapSid: String) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncMap
            func update(serviceSid: String, mapSid: String, _ request: TwilioSyncContracts.API.V1.Services.Maps.Request.Update) async throws(Twilio.Sync.Failure) -> Twilio.Sync.ServiceSyncMap
            func delete(serviceSid: String, mapSid: String) async throws(Twilio.Sync.Failure)
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Maps: HTTP.Interface {}

extension TwilioSyncContracts.API.V1.Services.Maps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Maps"
        HTTP.Query.form(TwilioSyncContracts.API.V1.Services.Maps.Request.ListQuery.self)
    }
}

extension TwilioSyncContracts.API.V1.Services.Maps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Maps"
        HTTP.Body.form(TwilioSyncContracts.API.V1.Services.Maps.Request.Create.self)
    }
}

extension TwilioSyncContracts.API.V1.Services.Maps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Maps"
        \.mapSid
    }
}

extension TwilioSyncContracts.API.V1.Services.Maps.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Maps"
        \.mapSid
        HTTP.Body.form(TwilioSyncContracts.API.V1.Services.Maps.Request.Update.self)
    }
}

extension TwilioSyncContracts.API.V1.Services.Maps.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "Maps"
        \.mapSid
    }
}

extension TwilioSyncContracts.API.V1.Services.Maps {
    public enum Request {}
}

extension TwilioSyncContracts.API.V1.Services.Maps.Request {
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

extension TwilioSyncContracts.API.V1.Services.Maps.Request {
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

extension TwilioSyncContracts.API.V1.Services.Maps.Request {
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

extension TwilioSyncContracts.API.V1.Services.Maps {
    public enum Reply {}
}

extension TwilioSyncContracts.API.V1.Services.Maps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var maps: [Twilio.Sync.ServiceSyncMap]?
        public var meta: TwilioSyncContracts.API.V1.Services.Maps.Reply.List.Meta?

        public init(maps: [Twilio.Sync.ServiceSyncMap]? = nil, meta: TwilioSyncContracts.API.V1.Services.Maps.Reply.List.Meta? = nil) {
            self.maps = maps
            self.meta = meta
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Maps.Reply.List {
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
