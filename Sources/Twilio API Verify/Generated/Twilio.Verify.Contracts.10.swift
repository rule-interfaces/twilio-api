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
    public struct Webhooks: Webhooks.Interface, Sendable {
        public protocol Interface {
            func list(
                serviceSid: String,
                _ query: TwilioVerifyContracts.API.V2.Services.Webhooks.Request.ListQuery
            ) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.Webhooks.Reply.List
            func create(serviceSid: String, _ request: TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Create) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceWebhook
            func get(serviceSid: String, sid: String) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceWebhook
            func update(serviceSid: String, sid: String, _ request: TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Update) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceWebhook
            func delete(serviceSid: String, sid: String) async throws(Twilio.Verify.Failure)
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Webhooks: HTTP.Interface {}

extension TwilioVerifyContracts.API.V2.Services.Webhooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "Webhooks"
        HTTP.Query.form(TwilioVerifyContracts.API.V2.Services.Webhooks.Request.ListQuery.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Webhooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Webhooks"
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Create.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Webhooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "Webhooks"
        \.sid
    }
}

extension TwilioVerifyContracts.API.V2.Services.Webhooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Webhooks"
        \.sid
        HTTP.Body.form(TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Update.self)
    }
}

extension TwilioVerifyContracts.API.V2.Services.Webhooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Services"
        \.serviceSid
        "Webhooks"
        \.sid
    }
}

extension TwilioVerifyContracts.API.V2.Services.Webhooks {
    public enum Request {}
}

extension TwilioVerifyContracts.API.V2.Services.Webhooks.Request {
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

extension TwilioVerifyContracts.API.V2.Services.Webhooks.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form::Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("EventTypes")
        public var eventTypes: [String]
        @Named("WebhookUrl")
        public var webhookUrl: String
        @Named("Status")
        public var status: TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Create.Status?
        @Named("Version")
        public var version: TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Create.Version?

        public init(
            friendlyName: String,
            eventTypes: [String],
            webhookUrl: String,
            status: TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Create.Status? = nil,
            version: TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Create.Version? = nil
        ) {
            self.friendlyName = friendlyName
            self.eventTypes = eventTypes
            self.webhookUrl = webhookUrl
            self.status = status
            self.version = version
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Webhooks.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form::Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("EventTypes")
        public var eventTypes: [String]?
        @Named("WebhookUrl")
        public var webhookUrl: String?
        @Named("Status")
        public var status: TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Update.Status?
        @Named("Version")
        public var version: TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Update.Version?

        public init(
            friendlyName: String? = nil,
            eventTypes: [String]? = nil,
            webhookUrl: String? = nil,
            status: TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Update.Status? = nil,
            version: TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Update.Version? = nil
        ) {
            self.friendlyName = friendlyName
            self.eventTypes = eventTypes
            self.webhookUrl = webhookUrl
            self.status = status
            self.version = version
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Webhooks {
    public enum Reply {}
}

extension TwilioVerifyContracts.API.V2.Services.Webhooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var webhooks: [Twilio.Verify.ServiceWebhook]?
        public var meta: TwilioVerifyContracts.API.V2.Services.Webhooks.Reply.List.Meta?

        public init(webhooks: [Twilio.Verify.ServiceWebhook]? = nil, meta: TwilioVerifyContracts.API.V2.Services.Webhooks.Reply.List.Meta? = nil) {
            self.webhooks = webhooks
            self.meta = meta
        }
    }
}

extension TwilioVerifyContracts.API.V2.Services.Webhooks.Reply.List {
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

extension TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Create.Status {
    public var description: String { rawValue }
}

extension TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Create.Version {
    public var description: String { rawValue }
}

extension TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Create {
    public enum Status: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case enabled
        case disabled
    }
}

extension TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Create {
    public enum Version: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case v1
        case v2
    }
}

extension TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Update.Version {
    public var description: String { rawValue }
}

extension TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Update {
    public enum Status: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case enabled
        case disabled
    }
}

extension TwilioVerifyContracts.API.V2.Services.Webhooks.Request.Update {
    public enum Version: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case v1
        case v2
    }
}
