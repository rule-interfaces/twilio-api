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

extension TwilioIntelligenceContracts.API.V2.Operators {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Custom: Custom.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.ListQuery
            ) async throws(Twilio.Intelligence.Failure)
                -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.ListHeaders, TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.List>
            func create(
                _ request: TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.Create
            ) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.CreateHeaders, Twilio.Intelligence.CustomOperator>
            func get(
                sid: String
            ) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.GetHeaders, Twilio.Intelligence.CustomOperator>
            func update(
                sid: String,
                _ headers: TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.UpdateHeaders,
                _ request: TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.Update
            ) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.UpdateHeaders, Twilio.Intelligence.CustomOperator>
            func delete(sid: String) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.DeleteHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom: HTTP.Interface {}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Operators/Custom"
        HTTP.Query.form(TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.ListHeaders>,
                HTTP.Reply.JSON<TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.List.Codec>
            >,
            Twilio.Intelligence.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.ListHeaders.self),
                HTTP.Reply.JSON(TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.List.coder)
            ),
            or: Twilio.Intelligence.Failure.refusal
        )
    }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Operators/Custom"
        HTTP.Body.form(TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Twilio.Intelligence.CustomOperator.Codec>
            >,
            Twilio.Intelligence.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.CreateHeaders.self), HTTP.Reply.JSON(Twilio.Intelligence.CustomOperator.coder)),
            or: Twilio.Intelligence.Failure.refusal
        )
    }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Operators/Custom"
        \.sid
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.GetHeaders>, HTTP.Reply.JSON<Twilio.Intelligence.CustomOperator.Codec>>,
            Twilio.Intelligence.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.GetHeaders.self), HTTP.Reply.JSON(Twilio.Intelligence.CustomOperator.coder)),
            or: Twilio.Intelligence.Failure.refusal
        )
    }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Operators/Custom"
        \.sid
        HTTP.Header.record(TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.UpdateHeaders.self)
        HTTP.Body.form(TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Twilio.Intelligence.CustomOperator.Codec>
            >,
            Twilio.Intelligence.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Twilio.Intelligence.CustomOperator.coder)),
            or: Twilio.Intelligence.Failure.refusal
        )
    }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Operators/Custom"
        \.sid
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.DeleteHeaders>, HTTP.Reply.Nothing>,
            Twilio.Intelligence.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.DeleteHeaders.self), HTTP.Reply.Nothing()), or: Twilio.Intelligence.Failure.refusal)
    }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom {
    public enum Request {}
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Availability")
        public var availability: TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.ListQuery.Availability?
        @Named("LanguageCode")
        public var languageCode: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            availability: TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.ListQuery.Availability? = nil,
            languageCode: String? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.availability = availability
            self.languageCode = languageCode
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("OperatorType")
        public var operatorType: String
        @Named("Config")
        public var config: [String: String]

        public init(friendlyName: String, operatorType: String, config: [String: String]) {
            self.friendlyName = friendlyName
            self.operatorType = operatorType
            self.config = config
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("Config")
        public var config: [String: String]

        public init(friendlyName: String, config: [String: String]) {
            self.friendlyName = friendlyName
            self.config = config
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom {
    public enum Reply {}
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply {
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

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var operators: [Twilio.Intelligence.CustomOperator]?
        public var meta: TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.List.Meta?

        public init(operators: [Twilio.Intelligence.CustomOperator]? = nil, meta: TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.List.Meta? = nil) {
            self.operators = operators
            self.meta = meta
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply {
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

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply {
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

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply {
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

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.ListQuery.Availability {
    public var description: String { rawValue }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.ListQuery {
    public enum Availability: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `internal`
        case beta
        case `public`
        case retired
        case generalAvailability = "general-availability"
        case deprecated
    }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.ListHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.ListHeaders {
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

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.List {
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

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.CreateHeaders {
    public static var names: [String] { ["ETag", "X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(eTag: eTag, xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.CreateHeaders {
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

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.GetHeaders {
    public static var names: [String] { ["ETag", "X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(eTag: eTag, xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.GetHeaders {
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

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.UpdateHeaders {
    public static var names: [String] { ["ETag", "X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(eTag: eTag, xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.UpdateHeaders {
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

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.DeleteHeaders {
    public static var names: [String] { ["X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.DeleteHeaders {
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
