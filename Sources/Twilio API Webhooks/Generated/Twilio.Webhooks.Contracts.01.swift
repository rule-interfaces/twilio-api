public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Twilio_API_Webhooks_Types

extension TwilioWebhooksContracts.API.V1.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SharedKeys: SharedKeys.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request.ListQuery) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.SharedKeysList
            func create(
                _ headers: TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request.CreateHeaders,
                _ request: TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request.Create
            ) async throws(Twilio.Webhooks.Failure) -> HTTP.Reply.Message<TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Reply.CreateHeaders, Twilio.Webhooks.SharedKeyWithSecret>
            func get(sharedKeyId: String) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.SharedKey
            func update(sharedKeyId: String, _ request: TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request.Update) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.SharedKey
            func delete(sharedKeyId: String) async throws(Twilio.Webhooks.Failure)
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys: HTTP.Interface {}

extension TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Webhooks/SharedKeys"
        HTTP.Query.form(TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request.ListQuery.self)
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Webhooks/SharedKeys"
        HTTP.Header.record(TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Reply.CreateHeaders>,
                HTTP.Reply.JSON<Twilio.Webhooks.SharedKeyWithSecret.Codec>
            >,
            Twilio.Webhooks.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Reply.CreateHeaders.self), HTTP.Reply.JSON(Twilio.Webhooks.SharedKeyWithSecret.coder)),
            or: Twilio.Webhooks.Failure.refusal
        )
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Webhooks/SharedKeys"
        \.sharedKeyId
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/Webhooks/SharedKeys"
        \.sharedKeyId
        HTTP.Body.json(TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request.Update.self)
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Webhooks/SharedKeys"
        \.sharedKeyId
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys {
    public enum Request {}
}

extension TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("friendlyName")
        public var friendlyName: String?

        public init(friendlyName: String? = nil) {
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("friendlyName")
        public var friendlyName: String?

        public init(friendlyName: String? = nil) {
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys {
    public enum Reply {}
}

extension TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var operationId: String?

        public init(operationId: String? = nil) {
            self.operationId = operationId
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Reply.CreateHeaders {
    public static var names: [String] { ["Operation-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId)
    }

    public var values: Values { .init(operationId: operationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.SharedKeys.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Operation-Id")
        public var operationId: String?

        public init(operationId: String? = nil) {
            self.operationId = operationId
        }
    }
}
