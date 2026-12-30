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

extension TwilioSyncContracts.API.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Documents: Documents.Interface, Sendable {
        public protocol Interface {
            var permissions: TwilioSyncContracts.API.V1.Services.Documents.Permissions { get }
            func list(
                serviceSid: String,
                _ query: TwilioSyncContracts.API.V1.Services.Documents.Request.ListQuery
            ) async throws(Twilio.Sync.Failure) -> TwilioSyncContracts.API.V1.Services.Documents.Reply.List
            func create(
                serviceSid: String,
                _ request: TwilioSyncContracts.API.V1.Services.Documents.Request.Create
            ) async throws(Twilio.Sync.Failure) -> HTTP.Reply.Message<TwilioSyncContracts.API.V1.Services.Documents.Reply.CreateHeaders, Twilio.Sync.ServiceDocument>
            func get(
                serviceSid: String,
                documentSid: String
            ) async throws(Twilio.Sync.Failure) -> HTTP.Reply.Message<TwilioSyncContracts.API.V1.Services.Documents.Reply.GetHeaders, Twilio.Sync.ServiceDocument>
            func update(
                serviceSid: String,
                documentSid: String,
                _ headers: TwilioSyncContracts.API.V1.Services.Documents.Request.UpdateHeaders,
                _ request: TwilioSyncContracts.API.V1.Services.Documents.Request.Update
            ) async throws(Twilio.Sync.Failure) -> HTTP.Reply.Message<TwilioSyncContracts.API.V1.Services.Documents.Reply.UpdateHeaders, Twilio.Sync.ServiceDocument>
            func delete(serviceSid: String, documentSid: String) async throws(Twilio.Sync.Failure)
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents: HTTP.Interface {}

extension TwilioSyncContracts.API.V1.Services.Documents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Documents"
        HTTP.Query.form(TwilioSyncContracts.API.V1.Services.Documents.Request.ListQuery.self)
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Documents"
        HTTP.Body.form(TwilioSyncContracts.API.V1.Services.Documents.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioSyncContracts.API.V1.Services.Documents.Reply.CreateHeaders>, HTTP.Reply.JSON<Twilio.Sync.ServiceDocument.Codec>>,
            Twilio.Sync.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioSyncContracts.API.V1.Services.Documents.Reply.CreateHeaders.self), HTTP.Reply.JSON(Twilio.Sync.ServiceDocument.coder)),
            or: Twilio.Sync.Failure.refusal
        )
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Documents"
        \.documentSid
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioSyncContracts.API.V1.Services.Documents.Reply.GetHeaders>, HTTP.Reply.JSON<Twilio.Sync.ServiceDocument.Codec>>,
            Twilio.Sync.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioSyncContracts.API.V1.Services.Documents.Reply.GetHeaders.self), HTTP.Reply.JSON(Twilio.Sync.ServiceDocument.coder)),
            or: Twilio.Sync.Failure.refusal
        )
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Documents"
        \.documentSid
        HTTP.Header.record(TwilioSyncContracts.API.V1.Services.Documents.Request.UpdateHeaders.self)
        HTTP.Body.form(TwilioSyncContracts.API.V1.Services.Documents.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioSyncContracts.API.V1.Services.Documents.Reply.UpdateHeaders>, HTTP.Reply.JSON<Twilio.Sync.ServiceDocument.Codec>>,
            Twilio.Sync.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioSyncContracts.API.V1.Services.Documents.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Twilio.Sync.ServiceDocument.coder)),
            or: Twilio.Sync.Failure.refusal
        )
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "Documents"
        \.documentSid
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents {
    public enum Request {}
}

extension TwilioSyncContracts.API.V1.Services.Documents.Request {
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

extension TwilioSyncContracts.API.V1.Services.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("Data")
        public var data: [String: String]?
        @Named("Ttl")
        public var ttl: Int64?

        public init(uniqueName: String? = nil, data: [String: String]? = nil, ttl: Int64? = nil) {
            self.uniqueName = uniqueName
            self.data = data
            self.ttl = ttl
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Data")
        public var data: [String: String]?
        @Named("Ttl")
        public var ttl: Int64?

        public init(data: [String: String]? = nil, ttl: Int64? = nil) {
            self.data = data
            self.ttl = ttl
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents {
    public enum Reply {}
}

extension TwilioSyncContracts.API.V1.Services.Documents.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var documents: [Twilio.Sync.ServiceDocument]?
        public var meta: TwilioSyncContracts.API.V1.Services.Documents.Reply.List.Meta?

        public init(documents: [Twilio.Sync.ServiceDocument]? = nil, meta: TwilioSyncContracts.API.V1.Services.Documents.Reply.List.Meta? = nil) {
            self.documents = documents
            self.meta = meta
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Reply.List {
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

extension TwilioSyncContracts.API.V1.Services.Documents.Reply.CreateHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Reply.GetHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Reply.UpdateHeaders {
    public static var names: [String] { ["ETag"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag)
    }

    public var values: Values { .init(eTag: eTag) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioSyncContracts.API.V1.Services.Documents.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?

        public init(eTag: String? = nil) {
            self.eTag = eTag
        }
    }
}
