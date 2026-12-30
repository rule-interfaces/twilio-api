public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Sync_Types

extension TwilioSyncContracts.API.V1.Services.Lists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func get(
                serviceSid: String,
                listSid: String,
                index: Int64
            ) async throws(Twilio.Sync.Failure) -> HTTP.Reply.Message<TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.GetHeaders, Twilio.Sync.ServiceSyncListItem>
            func update(
                serviceSid: String,
                listSid: String,
                index: Int64,
                _ headers: TwilioSyncContracts.API.V1.Services.Lists.Items.Request.UpdateHeaders,
                _ request: TwilioSyncContracts.API.V1.Services.Lists.Items.Request.Update
            ) async throws(Twilio.Sync.Failure) -> HTTP.Reply.Message<TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.UpdateHeaders, Twilio.Sync.ServiceSyncListItem>
            func delete(serviceSid: String, listSid: String, index: Int64, _ headers: TwilioSyncContracts.API.V1.Services.Lists.Items.Request.DeleteHeaders) async throws(Twilio.Sync.Failure)
            func list(
                serviceSid: String,
                listSid: String,
                _ query: TwilioSyncContracts.API.V1.Services.Lists.Items.Request.ListQuery
            ) async throws(Twilio.Sync.Failure) -> TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.List
            func create(
                serviceSid: String,
                listSid: String,
                _ request: TwilioSyncContracts.API.V1.Services.Lists.Items.Request.Create
            ) async throws(Twilio.Sync.Failure) -> HTTP.Reply.Message<TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.CreateHeaders, Twilio.Sync.ServiceSyncListItem>
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items: HTTP.Interface {}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Lists"
        \.listSid
        "Items"
        \.index
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.GetHeaders>, HTTP.Reply.JSON<Twilio.Sync.ServiceSyncListItem.Codec>>,
            Twilio.Sync.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.GetHeaders.self), HTTP.Reply.JSON(Twilio.Sync.ServiceSyncListItem.coder)),
            or: Twilio.Sync.Failure.refusal
        )
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Lists"
        \.listSid
        "Items"
        \.index
        HTTP.Header.record(TwilioSyncContracts.API.V1.Services.Lists.Items.Request.UpdateHeaders.self)
        HTTP.Body.form(TwilioSyncContracts.API.V1.Services.Lists.Items.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.UpdateHeaders>, HTTP.Reply.JSON<Twilio.Sync.ServiceSyncListItem.Codec>>,
            Twilio.Sync.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Twilio.Sync.ServiceSyncListItem.coder)),
            or: Twilio.Sync.Failure.refusal
        )
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "Lists"
        \.listSid
        "Items"
        \.index
        HTTP.Header.record(TwilioSyncContracts.API.V1.Services.Lists.Items.Request.DeleteHeaders.self)
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Lists"
        \.listSid
        "Items"
        HTTP.Query.form(TwilioSyncContracts.API.V1.Services.Lists.Items.Request.ListQuery.self)
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Lists"
        \.listSid
        "Items"
        HTTP.Body.form(TwilioSyncContracts.API.V1.Services.Lists.Items.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.CreateHeaders>, HTTP.Reply.JSON<Twilio.Sync.ServiceSyncListItem.Codec>>,
            Twilio.Sync.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.CreateHeaders.self), HTTP.Reply.JSON(Twilio.Sync.ServiceSyncListItem.coder)),
            or: Twilio.Sync.Failure.refusal
        )
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items {
    public enum Request {}
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Data")
        public var data: [String: String]?
        @Named("Ttl")
        public var ttl: Int64?
        @Named("ItemTtl")
        public var itemTtl: Int64?
        @Named("CollectionTtl")
        public var collectionTtl: Int64?

        public init(data: [String: String]? = nil, ttl: Int64? = nil, itemTtl: Int64? = nil, collectionTtl: Int64? = nil) {
            self.data = data
            self.ttl = ttl
            self.itemTtl = itemTtl
            self.collectionTtl = collectionTtl
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Order")
        public var order: TwilioSyncContracts.API.V1.Services.Lists.Items.Request.ListQuery.Order?
        @Named("From")
        public var from: String?
        @Named("Bounds")
        public var bounds: TwilioSyncContracts.API.V1.Services.Lists.Items.Request.ListQuery.Bounds?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            order: TwilioSyncContracts.API.V1.Services.Lists.Items.Request.ListQuery.Order? = nil,
            from: String? = nil,
            bounds: TwilioSyncContracts.API.V1.Services.Lists.Items.Request.ListQuery.Bounds? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.order = order
            self.from = from
            self.bounds = bounds
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Data")
        public var data: [String: String]
        @Named("Ttl")
        public var ttl: Int64?
        @Named("ItemTtl")
        public var itemTtl: Int64?
        @Named("CollectionTtl")
        public var collectionTtl: Int64?

        public init(data: [String: String], ttl: Int64? = nil, itemTtl: Int64? = nil, collectionTtl: Int64? = nil) {
            self.data = data
            self.ttl = ttl
            self.itemTtl = itemTtl
            self.collectionTtl = collectionTtl
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items {
    public enum Reply {}
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var items: [Twilio.Sync.ServiceSyncListItem]?
        public var meta: TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.List.Meta?

        public init(items: [Twilio.Sync.ServiceSyncListItem]? = nil, meta: TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.List.Meta? = nil) {
            self.items = items
            self.meta = meta
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.UpdateHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Request.DeleteHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Request.ListQuery.Bounds {
    public var description: String { rawValue }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Request.ListQuery {
    public enum Bounds: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inclusive
        case exclusive
    }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.List {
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

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.CreateHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSyncContracts.API.V1.Services.Lists.Items.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}
