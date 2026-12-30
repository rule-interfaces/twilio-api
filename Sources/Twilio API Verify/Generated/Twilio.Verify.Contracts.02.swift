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

extension TwilioVerifyContracts.API.V2.Services.RateLimits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Buckets: Buckets.Interface, Sendable {
        public protocol Interface {
            func list(
                serviceSid: String,
                rateLimitSid: String,
                _ query: TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Request.ListQuery
            ) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Reply.List
            func create(
                serviceSid: String,
                rateLimitSid: String,
                _ request: TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Request.Create
            ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceRateLimitBucket
            func get(serviceSid: String, rateLimitSid: String, sid: String) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceRateLimitBucket
            func update(
                serviceSid: String,
                rateLimitSid: String,
                sid: String,
                _ request: TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Request.Update
            ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceRateLimitBucket
            func delete(serviceSid: String, rateLimitSid: String, sid: String) async throws(Twilio.Verify.Failure)
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets: HTTP.Interface {}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "RateLimits"
        \.rateLimitSid
        "Buckets"
        HTTP.Query.form(TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Request.ListQuery.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "RateLimits"
        \.rateLimitSid
        "Buckets"
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Request.Create.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "RateLimits"
        \.rateLimitSid
        "Buckets"
        \.sid
    }
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "RateLimits"
        \.rateLimitSid
        "Buckets"
        \.sid
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Request.Update.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Services"
        \.serviceSid
        "RateLimits"
        \.rateLimitSid
        "Buckets"
        \.sid
    }
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets {
    public enum Request {}
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Request {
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

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form::Form.Coded {
        @Named("Max")
        public var max: Int64
        @Named("Interval")
        public var interval: Int64

        public init(max: Int64, interval: Int64) {
            self.max = max
            self.interval = interval
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form::Form.Coded {
        @Named("Max")
        public var max: Int64?
        @Named("Interval")
        public var interval: Int64?

        public init(max: Int64? = nil, interval: Int64? = nil) {
            self.max = max
            self.interval = interval
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets {
    public enum Reply {}
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var buckets: [Twilio.Verify.ServiceRateLimitBucket]?
        public var meta: TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Reply.List.Meta?

        public init(buckets: [Twilio.Verify.ServiceRateLimitBucket]? = nil, meta: TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Reply.List.Meta? = nil) {
            self.buckets = buckets
            self.meta = meta
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Reply.List {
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
