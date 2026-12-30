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
import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import Twilio_API_Webhooks_Types

extension TwilioWebhooksContracts.API.V1.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.ListQuery) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.RulesList
            func create(
                _ headers: TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.CreateHeaders,
                _ request: Twilio.Webhooks.PostRule
            ) async throws(Twilio.Webhooks.Failure) -> HTTP.Reply.Message<TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply.CreateHeaders, Twilio.Webhooks.RuleOperationResponse>
            func get(ruleId: String) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.Rule
            func update(
                ruleId: String,
                _ headers: TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.UpdateHeaders,
                _ request: Twilio.Webhooks.PatchRule
            ) async throws(Twilio.Webhooks.Failure) -> HTTP.Reply.Message<TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply.UpdateHeaders, Twilio.Webhooks.RuleOperationResponse>
            func delete(
                ruleId: String,
                _ headers: TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.DeleteHeaders
            ) async throws(Twilio.Webhooks.Failure) -> HTTP.Reply.Message<TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply.DeleteHeaders, Twilio.Webhooks.RuleOperationResponse>
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules: HTTP.Interface {}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Webhooks/Rules"
        HTTP.Query.form(TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.ListQuery.self)
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Webhooks/Rules"
        HTTP.Header.record(TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.CreateHeaders.self)
        HTTP.Body.json(Twilio.Webhooks.PostRule.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply.CreateHeaders>, HTTP.Reply.JSON<Twilio.Webhooks.RuleOperationResponse.Codec>>,
            Twilio.Webhooks.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply.CreateHeaders.self), HTTP.Reply.JSON(Twilio.Webhooks.RuleOperationResponse.coder)),
            or: Twilio.Webhooks.Failure.refusal
        )
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Webhooks/Rules"
        \.ruleId
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/Webhooks/Rules"
        \.ruleId
        HTTP.Header.record(TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.UpdateHeaders.self)
        HTTP.Body.json(Twilio.Webhooks.PatchRule.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply.UpdateHeaders>, HTTP.Reply.JSON<Twilio.Webhooks.RuleOperationResponse.Codec>>,
            Twilio.Webhooks.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply.UpdateHeaders.self), HTTP.Reply.JSON(Twilio.Webhooks.RuleOperationResponse.coder)),
            or: Twilio.Webhooks.Failure.refusal
        )
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Webhooks/Rules"
        \.ruleId
        HTTP.Header.record(TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.DeleteHeaders.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply.DeleteHeaders>, HTTP.Reply.JSON<Twilio.Webhooks.RuleOperationResponse.Codec>>,
            Twilio.Webhooks.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply.DeleteHeaders.self), HTTP.Reply.JSON(Twilio.Webhooks.RuleOperationResponse.coder)),
            or: Twilio.Webhooks.Failure.refusal
        )
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules {
    public enum Request {}
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("settingId")
        public var settingId: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil, settingId: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.settingId = settingId
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules {
    public enum Reply {}
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var operationId: String?
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var retryAfter: Int64?

        public init(operationId: String? = nil, location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, retryAfter: Int64? = nil) {
            self.operationId = operationId
            self.location = location
            self.retryAfter = retryAfter
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var operationId: String?
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var retryAfter: Int64?

        public init(operationId: String? = nil, location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, retryAfter: Int64? = nil) {
            self.operationId = operationId
            self.location = location
            self.retryAfter = retryAfter
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var operationId: String?
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var retryAfter: Int64?

        public init(operationId: String? = nil, location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, retryAfter: Int64? = nil) {
            self.operationId = operationId
            self.location = location
            self.retryAfter = retryAfter
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply.CreateHeaders {
    public static var names: [String] { ["Operation-Id", "Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Operation-Id")
        public var operationId: String?
        @Named("Location")
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Retry-After")
        public var retryAfter: Int64?

        public init(operationId: String? = nil, location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, retryAfter: Int64? = nil) {
            self.operationId = operationId
            self.location = location
            self.retryAfter = retryAfter
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.UpdateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply.UpdateHeaders {
    public static var names: [String] { ["Operation-Id", "Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Operation-Id")
        public var operationId: String?
        @Named("Location")
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Retry-After")
        public var retryAfter: Int64?

        public init(operationId: String? = nil, location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, retryAfter: Int64? = nil) {
            self.operationId = operationId
            self.location = location
            self.retryAfter = retryAfter
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.DeleteHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply.DeleteHeaders {
    public static var names: [String] { ["Operation-Id", "Location", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, location: values.location, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, location: location, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Rules.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Operation-Id")
        public var operationId: String?
        @Named("Location")
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Retry-After")
        public var retryAfter: Int64?

        public init(operationId: String? = nil, location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, retryAfter: Int64? = nil) {
            self.operationId = operationId
            self.location = location
            self.retryAfter = retryAfter
        }
    }
}
