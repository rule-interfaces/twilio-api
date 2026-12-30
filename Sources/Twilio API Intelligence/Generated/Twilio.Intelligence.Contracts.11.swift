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
public import Twilio_API_Intelligence_Types

extension TwilioIntelligenceContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            var operators: TwilioIntelligenceContracts.API.V2.Services.Operators { get }
            func list(
                _ query: TwilioIntelligenceContracts.API.V2.Services.Request.ListQuery
            ) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Services.Reply.ListHeaders, TwilioIntelligenceContracts.API.V2.Services.Reply.List>
            func create(
                _ request: TwilioIntelligenceContracts.API.V2.Services.Request.Create
            ) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Services.Reply.CreateHeaders, Twilio.Intelligence.Service>
            func get(serviceSid: String) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Services.Reply.GetHeaders, Twilio.Intelligence.Service>
            func update(
                serviceSid: String,
                _ headers: TwilioIntelligenceContracts.API.V2.Services.Request.UpdateHeaders,
                _ request: TwilioIntelligenceContracts.API.V2.Services.Request.Update
            ) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Services.Reply.UpdateHeaders, Twilio.Intelligence.Service>
            func delete(serviceSid: String) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Services.Reply.DeleteHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Services: HTTP.Interface {}

extension TwilioIntelligenceContracts.API.V2.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        HTTP.Query.form(TwilioIntelligenceContracts.API.V2.Services.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioIntelligenceContracts.API.V2.Services.Reply.ListHeaders>,
                HTTP.Reply.JSON<TwilioIntelligenceContracts.API.V2.Services.Reply.List.Codec>
            >,
            Twilio.Intelligence.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioIntelligenceContracts.API.V2.Services.Reply.ListHeaders.self), HTTP.Reply.JSON(TwilioIntelligenceContracts.API.V2.Services.Reply.List.coder)),
            or: Twilio.Intelligence.Failure.refusal
        )
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        HTTP.Body.form(TwilioIntelligenceContracts.API.V2.Services.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioIntelligenceContracts.API.V2.Services.Reply.CreateHeaders>, HTTP.Reply.JSON<Twilio.Intelligence.Service.Codec>>,
            Twilio.Intelligence.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioIntelligenceContracts.API.V2.Services.Reply.CreateHeaders.self), HTTP.Reply.JSON(Twilio.Intelligence.Service.coder)),
            or: Twilio.Intelligence.Failure.refusal
        )
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioIntelligenceContracts.API.V2.Services.Reply.GetHeaders>, HTTP.Reply.JSON<Twilio.Intelligence.Service.Codec>>,
            Twilio.Intelligence.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioIntelligenceContracts.API.V2.Services.Reply.GetHeaders.self), HTTP.Reply.JSON(Twilio.Intelligence.Service.coder)),
            or: Twilio.Intelligence.Failure.refusal
        )
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        HTTP.Header.record(TwilioIntelligenceContracts.API.V2.Services.Request.UpdateHeaders.self)
        HTTP.Body.form(TwilioIntelligenceContracts.API.V2.Services.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioIntelligenceContracts.API.V2.Services.Reply.UpdateHeaders>, HTTP.Reply.JSON<Twilio.Intelligence.Service.Codec>>,
            Twilio.Intelligence.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioIntelligenceContracts.API.V2.Services.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Twilio.Intelligence.Service.coder)),
            or: Twilio.Intelligence.Failure.refusal
        )
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Services"
        \.serviceSid
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioIntelligenceContracts.API.V2.Services.Reply.DeleteHeaders>, HTTP.Reply.Nothing>,
            Twilio.Intelligence.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(TwilioIntelligenceContracts.API.V2.Services.Reply.DeleteHeaders.self), HTTP.Reply.Nothing()), or: Twilio.Intelligence.Failure.refusal)
    }
}

extension TwilioIntelligenceContracts.API.V2.Services {
    public enum Request {}
}

extension TwilioIntelligenceContracts.API.V2.Services.Request {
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

extension TwilioIntelligenceContracts.API.V2.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("UniqueName")
        public var uniqueName: String
        @Named("AutoTranscribe")
        public var autoTranscribe: Bool?
        @Named("DataLogging")
        public var dataLogging: Bool?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("LanguageCode")
        public var languageCode: String?
        @Named("AutoRedaction")
        public var autoRedaction: Bool?
        @Named("MediaRedaction")
        public var mediaRedaction: Bool?
        @Named("WebhookUrl")
        public var webhookUrl: String?
        @Named("WebhookHttpMethod")
        public var webhookHttpMethod: TwilioIntelligenceContracts.API.V2.Services.Request.Create.WebhookHttpMethod?
        @Named("EncryptionCredentialSid")
        public var encryptionCredentialSid: String?

        public init(
            uniqueName: String,
            autoTranscribe: Bool? = nil,
            dataLogging: Bool? = nil,
            friendlyName: String? = nil,
            languageCode: String? = nil,
            autoRedaction: Bool? = nil,
            mediaRedaction: Bool? = nil,
            webhookUrl: String? = nil,
            webhookHttpMethod: TwilioIntelligenceContracts.API.V2.Services.Request.Create.WebhookHttpMethod? = nil,
            encryptionCredentialSid: String? = nil
        ) {
            self.uniqueName = uniqueName
            self.autoTranscribe = autoTranscribe
            self.dataLogging = dataLogging
            self.friendlyName = friendlyName
            self.languageCode = languageCode
            self.autoRedaction = autoRedaction
            self.mediaRedaction = mediaRedaction
            self.webhookUrl = webhookUrl
            self.webhookHttpMethod = webhookHttpMethod
            self.encryptionCredentialSid = encryptionCredentialSid
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("AutoTranscribe")
        public var autoTranscribe: Bool?
        @Named("DataLogging")
        public var dataLogging: Bool?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("AutoRedaction")
        public var autoRedaction: Bool?
        @Named("MediaRedaction")
        public var mediaRedaction: Bool?
        @Named("WebhookUrl")
        public var webhookUrl: String?
        @Named("WebhookHttpMethod")
        public var webhookHttpMethod: TwilioIntelligenceContracts.API.V2.Services.Request.Update.WebhookHttpMethod?
        @Named("EncryptionCredentialSid")
        public var encryptionCredentialSid: String?

        public init(
            autoTranscribe: Bool? = nil,
            dataLogging: Bool? = nil,
            friendlyName: String? = nil,
            uniqueName: String? = nil,
            autoRedaction: Bool? = nil,
            mediaRedaction: Bool? = nil,
            webhookUrl: String? = nil,
            webhookHttpMethod: TwilioIntelligenceContracts.API.V2.Services.Request.Update.WebhookHttpMethod? = nil,
            encryptionCredentialSid: String? = nil
        ) {
            self.autoTranscribe = autoTranscribe
            self.dataLogging = dataLogging
            self.friendlyName = friendlyName
            self.uniqueName = uniqueName
            self.autoRedaction = autoRedaction
            self.mediaRedaction = mediaRedaction
            self.webhookUrl = webhookUrl
            self.webhookHttpMethod = webhookHttpMethod
            self.encryptionCredentialSid = encryptionCredentialSid
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Services {
    public enum Reply {}
}

extension TwilioIntelligenceContracts.API.V2.Services.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRateLimitLimit: String?
        public var xRateLimitRemaining: String?
        public var xRateLimitConfig: String?

        public init(xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var services: [Twilio.Intelligence.Service]?
        public var meta: TwilioIntelligenceContracts.API.V2.Services.Reply.List.Meta?

        public init(services: [Twilio.Intelligence.Service]? = nil, meta: TwilioIntelligenceContracts.API.V2.Services.Reply.List.Meta? = nil) {
            self.services = services
            self.meta = meta
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?
        public var xRateLimitLimit: String?
        public var xRateLimitRemaining: String?
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?
        public var xRateLimitLimit: String?
        public var xRateLimitRemaining: String?
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?
        public var xRateLimitLimit: String?
        public var xRateLimitRemaining: String?
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?
        public var xRateLimitLimit: String?
        public var xRateLimitRemaining: String?
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Reply.ListHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V2.Services.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Rate-Limit-Limit")
        public var xRateLimitLimit: String?
        @Named("X-Rate-Limit-Remaining")
        public var xRateLimitRemaining: String?
        @Named("X-Rate-Limit-Config")
        public var xRateLimitConfig: String?

        public init(xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Reply.List {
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

extension TwilioIntelligenceContracts.API.V2.Services.Request.Create.WebhookHttpMethod {
    public var description: String { rawValue }
}

extension TwilioIntelligenceContracts.API.V2.Services.Request.Create {
    public enum WebhookHttpMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
        case null = "NULL"
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Reply.CreateHeaders {
    public static var names: [String] { ["ETag", "X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(eTag: eTag, xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V2.Services.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?
        @Named("X-Rate-Limit-Limit")
        public var xRateLimitLimit: String?
        @Named("X-Rate-Limit-Remaining")
        public var xRateLimitRemaining: String?
        @Named("X-Rate-Limit-Config")
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Reply.GetHeaders {
    public static var names: [String] { ["ETag", "X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(eTag: eTag, xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V2.Services.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?
        @Named("X-Rate-Limit-Limit")
        public var xRateLimitLimit: String?
        @Named("X-Rate-Limit-Remaining")
        public var xRateLimitRemaining: String?
        @Named("X-Rate-Limit-Config")
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V2.Services.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Request.Update.WebhookHttpMethod {
    public var description: String { rawValue }
}

extension TwilioIntelligenceContracts.API.V2.Services.Request.Update {
    public enum WebhookHttpMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
        case null = "NULL"
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Reply.UpdateHeaders {
    public static var names: [String] { ["ETag", "X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(eTag: eTag, xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V2.Services.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?
        @Named("X-Rate-Limit-Limit")
        public var xRateLimitLimit: String?
        @Named("X-Rate-Limit-Remaining")
        public var xRateLimitRemaining: String?
        @Named("X-Rate-Limit-Config")
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Services.Reply.DeleteHeaders {
    public static var names: [String] { ["ETag", "X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(eTag: eTag, xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V2.Services.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?
        @Named("X-Rate-Limit-Limit")
        public var xRateLimitLimit: String?
        @Named("X-Rate-Limit-Remaining")
        public var xRateLimitRemaining: String?
        @Named("X-Rate-Limit-Config")
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}
