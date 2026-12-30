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
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.ListQuery) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.SettingsList
            func create(
                _ headers: TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.CreateHeaders,
                _ request: TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.Create
            ) async throws(Twilio.Webhooks.Failure) -> HTTP.Reply.Message<TwilioWebhooksContracts.API.V1.Webhooks.Settings.Reply.CreateHeaders, Twilio.Webhooks.Setting>
            func get(settingId: String) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.Setting
            func update(settingId: String, _ request: TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.Update) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.Setting
            func delete(settingId: String) async throws(Twilio.Webhooks.Failure)
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings: HTTP.Interface {}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Webhooks/Settings"
        HTTP.Query.form(TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.ListQuery.self)
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Webhooks/Settings"
        HTTP.Header.record(TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.CreateHeaders.self)
        HTTP.Body.json(TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioWebhooksContracts.API.V1.Webhooks.Settings.Reply.CreateHeaders>, HTTP.Reply.JSON<Twilio.Webhooks.Setting.Codec>>,
            Twilio.Webhooks.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioWebhooksContracts.API.V1.Webhooks.Settings.Reply.CreateHeaders.self), HTTP.Reply.JSON(Twilio.Webhooks.Setting.coder)),
            or: Twilio.Webhooks.Failure.refusal
        )
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Webhooks/Settings"
        \.settingId
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/Webhooks/Settings"
        \.settingId
        HTTP.Body.json(TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.Update.self)
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Webhooks/Settings"
        \.settingId
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings {
    public enum Request {}
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        @Named("authProfileId")
        public var authProfileId: String?
        @Named("sharedKeyId")
        public var sharedKeyId: String?
        public var type: TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.ListQuery.TypeValue?

        public init(
            pageSize: Int64? = nil,
            pageToken: String? = nil,
            authProfileId: String? = nil,
            sharedKeyId: String? = nil,
            type: TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.ListQuery.TypeValue? = nil
        ) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.authProfileId = authProfileId
            self.sharedKeyId = sharedKeyId
            self.type = type
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var auth: Twilio.Webhooks.PostAuthSetting
        @Named("friendlyName")
        public var friendlyName: String?
        public var description: String?
        public var signature: Twilio.Webhooks.SignatureSetting?
        public var connection: Twilio.Webhooks.ConnectionSetting?
        @Named("edgeZones")
        public var edgeZones: Twilio.Webhooks.EdgeZones?

        public init(
            auth: Twilio.Webhooks.PostAuthSetting,
            friendlyName: String? = nil,
            description: String? = nil,
            signature: Twilio.Webhooks.SignatureSetting? = nil,
            connection: Twilio.Webhooks.ConnectionSetting? = nil,
            edgeZones: Twilio.Webhooks.EdgeZones? = nil
        ) {
            self.auth = auth
            self.friendlyName = friendlyName
            self.description = description
            self.signature = signature
            self.connection = connection
            self.edgeZones = edgeZones
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("friendlyName")
        public var friendlyName: String?
        public var description: String?

        public init(friendlyName: String? = nil, description: String? = nil) {
            self.friendlyName = friendlyName
            self.description = description
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings {
    public enum Reply {}
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var operationId: String?

        public init(operationId: String? = nil) {
            self.operationId = operationId
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer = "CUSTOMER"
        case system = "SYSTEM"
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.CreateHeaders {
    public static var names: [String] { ["Idempotency-Key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Idempotency-Key")
        public var idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings.Reply.CreateHeaders {
    public static var names: [String] { ["Operation-Id"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId)
    }

    public var values: Values { .init(operationId: operationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Settings.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Operation-Id")
        public var operationId: String?

        public init(operationId: String? = nil) {
            self.operationId = operationId
        }
    }
}
