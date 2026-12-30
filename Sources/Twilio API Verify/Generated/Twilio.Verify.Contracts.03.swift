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
public import Twilio_API_Verify_Types

extension TwilioVerifyContracts.API.V2.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RateLimits: RateLimits.Interface, Sendable {
        public protocol Interface {
            var buckets: TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets { get }
            func list(
                serviceSid: String,
                _ query: TwilioVerifyContracts.API.V2.Services.RateLimits.Request.ListQuery
            ) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.RateLimits.Reply.List
            func create(serviceSid: String, _ request: TwilioVerifyContracts.API.V2.Services.RateLimits.Request.Create) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceRateLimit
            func get(serviceSid: String, rateLimitSid: String) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceRateLimit
            func update(
                serviceSid: String,
                rateLimitSid: String,
                _ request: TwilioVerifyContracts.API.V2.Services.RateLimits.Request.Update
            ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceRateLimit
            func delete(serviceSid: String, rateLimitSid: String) async throws(Twilio.Verify.Failure)
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits: HTTP.Interface {}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "RateLimits"
        HTTP.Query.form(TwilioVerifyContracts.API.V2.Services.RateLimits.Request.ListQuery.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "RateLimits"
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.RateLimits.Request.Create.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "RateLimits"
        \.rateLimitSid
    }
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "RateLimits"
        \.rateLimitSid
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.RateLimits.Request.Update.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Services"
        \.serviceSid
        "RateLimits"
        \.rateLimitSid
    }
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits {
    public enum Request {}
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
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

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form::Form.Coded {
        @Named("UniqueName")
        public var uniqueName: String
        @Named("Description")
        public var description: String?

        public init(uniqueName: String, description: String? = nil) {
            self.uniqueName = uniqueName
            self.description = description
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form::Form.Coded {
        @Named("Description")
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits {
    public enum Reply {}
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var rateLimits: [Twilio.Verify.ServiceRateLimit]?
        public var meta: TwilioVerifyContracts.API.V2.Services.RateLimits.Reply.List.Meta?

        public init(rateLimits: [Twilio.Verify.ServiceRateLimit]? = nil, meta: TwilioVerifyContracts.API.V2.Services.RateLimits.Reply.List.Meta? = nil) {
            self.rateLimits = rateLimits
            self.meta = meta
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Reply.List {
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
