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
    public struct AuthProfiles: AuthProfiles.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Request.ListQuery) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.AuthProfileList
            func create(
                _ headers: TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Request.CreateHeaders,
                _ request: Twilio.Webhooks.PostAuthProfile
            ) async throws(Twilio.Webhooks.Failure) -> HTTP.Reply.Message<TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Reply.CreateHeaders, Twilio.Webhooks.AuthProfile>
            func get(authProfileId: String) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.AuthProfile
            func update(authProfileId: String, _ request: TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Request.Update) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.AuthProfile
            func delete(authProfileId: String) async throws(Twilio.Webhooks.Failure)
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles: HTTP.Interface {}

extension TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Webhooks/AuthProfiles"
        HTTP.Query.form(TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Request.ListQuery.self)
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Webhooks/AuthProfiles"
        HTTP.Header.record(TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Request.CreateHeaders.self)
        HTTP.Body.json(Twilio.Webhooks.PostAuthProfile.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Reply.CreateHeaders>, HTTP.Reply.JSON<Twilio.Webhooks.AuthProfile.Codec>>,
            Twilio.Webhooks.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Reply.CreateHeaders.self), HTTP.Reply.JSON(Twilio.Webhooks.AuthProfile.coder)),
            or: Twilio.Webhooks.Failure.refusal
        )
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Webhooks/AuthProfiles"
        \.authProfileId
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/Webhooks/AuthProfiles"
        \.authProfileId
        HTTP.Body.json(TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Request.Update.self)
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Webhooks/AuthProfiles"
        \.authProfileId
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles {
    public enum Request {}
}

extension TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Request {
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

extension TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("friendlyName")
        public var friendlyName: String?

        public init(friendlyName: String? = nil) {
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles {
    public enum Reply {}
}

extension TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var operationId: String?

        public init(operationId: String? = nil) {
            self.operationId = operationId
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Reply.CreateHeaders {
    public static var names: [String] { ["Operation-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId)
    }

    public var values: Values { .init(operationId: operationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.AuthProfiles.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Operation-Id")
        public var operationId: String?

        public init(operationId: String? = nil) {
            self.operationId = operationId
        }
    }
}
