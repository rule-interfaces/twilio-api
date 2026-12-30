public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_IP_Messaging_Types

extension TwilioIPMessagingContracts.API.V2.Services.Channels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func get(serviceSid: String, channelSid: String, sid: String) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannelMember
            func update(
                serviceSid: String,
                channelSid: String,
                sid: String,
                _ headers: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.UpdateHeaders,
                _ request: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.Update
            ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannelMember
            func delete(
                serviceSid: String,
                channelSid: String,
                sid: String,
                _ headers: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.DeleteHeaders
            ) async throws(Twilio.IP.Messaging.Failure)
            func list(
                serviceSid: String,
                channelSid: String,
                _ query: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.ListQuery
            ) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Reply.List
            func create(
                serviceSid: String,
                channelSid: String,
                _ headers: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.CreateHeaders,
                _ request: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.Create
            ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannelMember
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members: HTTP.Interface {}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Members"
        \.sid
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Members"
        \.sid
        HTTP.Header.record(TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.UpdateHeaders.self)
        HTTP.Body.form(TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.Update.self)
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Members"
        \.sid
        HTTP.Header.record(TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.DeleteHeaders.self)
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Members"
        HTTP.Query.form(TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.ListQuery.self)
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Members"
        HTTP.Header.record(TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.CreateHeaders.self)
        HTTP.Body.form(TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.Create.self)
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members {
    public enum Request {}
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.UpdateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("RoleSid")
        public var roleSid: String?
        @Named("LastConsumedMessageIndex")
        public var lastConsumedMessageIndex: Int64?
        @Named("LastConsumptionTimestamp")
        public var lastConsumptionTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Attributes")
        public var attributes: String?

        public init(
            roleSid: String? = nil,
            lastConsumedMessageIndex: Int64? = nil,
            lastConsumptionTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            attributes: String? = nil
        ) {
            self.roleSid = roleSid
            self.lastConsumedMessageIndex = lastConsumedMessageIndex
            self.lastConsumptionTimestamp = lastConsumptionTimestamp
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.attributes = attributes
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.DeleteHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Identity")
        public var identity: [String]?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(identity: [String]? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.identity = identity
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.CreateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Identity")
        public var identity: String
        @Named("RoleSid")
        public var roleSid: String?
        @Named("LastConsumedMessageIndex")
        public var lastConsumedMessageIndex: Int64?
        @Named("LastConsumptionTimestamp")
        public var lastConsumptionTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Attributes")
        public var attributes: String?

        public init(
            identity: String,
            roleSid: String? = nil,
            lastConsumedMessageIndex: Int64? = nil,
            lastConsumptionTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            attributes: String? = nil
        ) {
            self.identity = identity
            self.roleSid = roleSid
            self.lastConsumedMessageIndex = lastConsumedMessageIndex
            self.lastConsumptionTimestamp = lastConsumptionTimestamp
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.attributes = attributes
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members {
    public enum Reply {}
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var members: [Twilio.IP.Messaging.V2ServiceChannelMember]?
        public var meta: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Reply.List.Meta?

        public init(members: [Twilio.IP.Messaging.V2ServiceChannelMember]? = nil, meta: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Reply.List.Meta? = nil) {
            self.members = members
            self.meta = meta
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.UpdateHeaders.Values.XTwilioWebhookEnabled {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.UpdateHeaders.Values {
    public enum XTwilioWebhookEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.UpdateHeaders {
    public static var names: [String] { ["X-Twilio-Webhook-Enabled"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioWebhookEnabled: values.xTwilioWebhookEnabled)
    }

    public var values: Values { .init(xTwilioWebhookEnabled: xTwilioWebhookEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Webhook-Enabled")
        public var xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.UpdateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.DeleteHeaders.Values.XTwilioWebhookEnabled {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.DeleteHeaders.Values {
    public enum XTwilioWebhookEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.DeleteHeaders {
    public static var names: [String] { ["X-Twilio-Webhook-Enabled"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioWebhookEnabled: values.xTwilioWebhookEnabled)
    }

    public var values: Values { .init(xTwilioWebhookEnabled: xTwilioWebhookEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Webhook-Enabled")
        public var xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.DeleteHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Reply.List {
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

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.CreateHeaders.Values.XTwilioWebhookEnabled {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.CreateHeaders.Values {
    public enum XTwilioWebhookEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.CreateHeaders {
    public static var names: [String] { ["X-Twilio-Webhook-Enabled"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioWebhookEnabled: values.xTwilioWebhookEnabled)
    }

    public var values: Values { .init(xTwilioWebhookEnabled: xTwilioWebhookEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Webhook-Enabled")
        public var xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.CreateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}
