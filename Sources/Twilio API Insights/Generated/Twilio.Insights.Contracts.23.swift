public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Twilio_API_Insights_Types

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct QueryJobs: QueryJobs.Interface, Sendable {
        public protocol Interface {
            var results: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Results { get }
            func list(_ query: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.ListQuery) async throws(Twilio.Insights.Failure) -> Twilio.Insights.QueryJobListResponse
            func create(
                _ headers: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.CreateHeaders,
                _ request: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.Create
            ) async throws(Twilio.Insights.Failure)
                -> HTTP.Reply.Message<TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply.CreateHeaders, Twilio.Insights.QueryJobSubmitResponse>
            func get(
                operationId: String
            ) async throws(Twilio.Insights.Failure)
                -> HTTP.Reply.Message<TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply.GetHeaders, Twilio.Insights.QueryJobStatusResponse>
            func delete(
                operationId: String
            ) async throws(Twilio.Insights.Failure)
                -> HTTP.Reply.Message<TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply.DeleteHeaders, Twilio.Insights.QueryJobStatusResponse>
        }
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs: HTTP.Interface {}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/InsightsDomains/Conversations/QueryJobs"
        HTTP.Query.form(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.ListQuery.self)
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/InsightsDomains/Conversations/QueryJobs"
        HTTP.Header.record(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Twilio.Insights.QueryJobSubmitResponse.Codec>
            >,
            Twilio.Insights.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply.CreateHeaders.self),
                HTTP.Reply.JSON(Twilio.Insights.QueryJobSubmitResponse.coder)
            ),
            or: Twilio.Insights.Failure.refusal
        )
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/InsightsDomains/Conversations/QueryJobs"
        \.operationId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply.GetHeaders>,
                HTTP.Reply.JSON<Twilio.Insights.QueryJobStatusResponse.Codec>
            >,
            Twilio.Insights.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Twilio.Insights.QueryJobStatusResponse.coder)
            ),
            or: Twilio.Insights.Failure.refusal
        )
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v3/InsightsDomains/Conversations/QueryJobs"
        \.operationId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<Twilio.Insights.QueryJobStatusResponse.Codec>
            >,
            Twilio.Insights.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply.DeleteHeaders.self),
                HTTP.Reply.JSON(Twilio.Insights.QueryJobStatusResponse.coder)
            ),
            or: Twilio.Insights.Failure.refusal
        )
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs {
    public enum Request {}
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        public var status: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.ListQuery.Status?

        public init(pageSize: Int64? = nil, pageToken: String? = nil, status: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.ListQuery.Status? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.status = status
        }
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var query: Twilio.Insights.QueryDefinition
        public var domain: String?
        public var properties: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.Create.Properties?

        public init(
            query: Twilio.Insights.QueryDefinition,
            domain: String? = nil,
            properties: TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.Create.Properties? = nil
        ) {
            self.query = query
            self.domain = domain
            self.properties = properties
        }
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs {
    public enum Reply {}
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var retryAfter: Int64?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, retryAfter: Int64? = nil) {
            self.location = location
            self.retryAfter = retryAfter
        }
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var retryAfter: Int64?

        public init(retryAfter: Int64? = nil) {
            self.retryAfter = retryAfter
        }
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var retryAfter: Int64?

        public init(retryAfter: Int64? = nil) {
            self.retryAfter = retryAfter
        }
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending = "PENDING"
        case running = "RUNNING"
        case cancelled = "CANCELLED"
        case completed = "COMPLETED"
        case failed = "FAILED"
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Properties: Hashable, Sendable, JSON.Coded {
        public var timezone: String?

        public init(timezone: String? = nil) {
            self.timezone = timezone
        }
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply.CreateHeaders {
    public static var names: [String] { ["Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Retry-After")
        public var retryAfter: Int64?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, retryAfter: Int64? = nil) {
            self.location = location
            self.retryAfter = retryAfter
        }
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply.GetHeaders {
    public static var names: [String] { ["Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(retryAfter: values.retryAfter)
    }

    public var values: Values { .init(retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Retry-After")
        public var retryAfter: Int64?

        public init(retryAfter: Int64? = nil) {
            self.retryAfter = retryAfter
        }
    }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply.DeleteHeaders {
    public static var names: [String] { ["Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(retryAfter: values.retryAfter)
    }

    public var values: Values { .init(retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioInsightsContracts.API.V3.InsightsDomains.Conversations.QueryJobs.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Retry-After")
        public var retryAfter: Int64?

        public init(retryAfter: Int64? = nil) {
            self.retryAfter = retryAfter
        }
    }
}
