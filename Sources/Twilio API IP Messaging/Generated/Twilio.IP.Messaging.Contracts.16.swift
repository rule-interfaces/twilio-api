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

extension TwilioIPMessagingContracts.API.V2.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Channels: Channels.Interface, Sendable {
        public protocol Interface {
            var webhooks: TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks { get }
            var invites: TwilioIPMessagingContracts.API.V2.Services.Channels.Invites { get }
            var members: TwilioIPMessagingContracts.API.V2.Services.Channels.Members { get }
            var messages: TwilioIPMessagingContracts.API.V2.Services.Channels.Messages { get }
            func list(
                serviceSid: String,
                _ query: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.ListQuery
            ) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V2.Services.Channels.Reply.List
            func create(
                serviceSid: String,
                _ headers: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.CreateHeaders,
                _ request: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.Create
            ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannel
            func get(serviceSid: String, channelSid: String) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannel
            func update(
                serviceSid: String,
                channelSid: String,
                _ headers: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.UpdateHeaders,
                _ request: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.Update
            ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannel
            func delete(serviceSid: String, channelSid: String, _ headers: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.DeleteHeaders) async throws(Twilio.IP.Messaging.Failure)
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels: HTTP.Interface {}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "Channels"
        HTTP.Query.form(TwilioIPMessagingContracts.API.V2.Services.Channels.Request.ListQuery.self)
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Channels"
        HTTP.Header.record(TwilioIPMessagingContracts.API.V2.Services.Channels.Request.CreateHeaders.self)
        HTTP.Body.form(TwilioIPMessagingContracts.API.V2.Services.Channels.Request.Create.self)
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "Channels"
        \.channelSid
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        HTTP.Header.record(TwilioIPMessagingContracts.API.V2.Services.Channels.Request.UpdateHeaders.self)
        HTTP.Body.form(TwilioIPMessagingContracts.API.V2.Services.Channels.Request.Update.self)
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        HTTP.Header.record(TwilioIPMessagingContracts.API.V2.Services.Channels.Request.DeleteHeaders.self)
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels {
    public enum Request {}
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Type")
        public var type: [TwilioIPMessagingContracts.API.V2.Services.Channels.Request.ListQuery.TypeValue]?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(type: [TwilioIPMessagingContracts.API.V2.Services.Channels.Request.ListQuery.TypeValue]? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.type = type
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.CreateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("Attributes")
        public var attributes: String?
        @Named("Type")
        public var type: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.Create.TypeValue?
        @Named("DateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("CreatedBy")
        public var createdBy: String?

        public init(
            friendlyName: String? = nil,
            uniqueName: String? = nil,
            attributes: String? = nil,
            type: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.Create.TypeValue? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil
        ) {
            self.friendlyName = friendlyName
            self.uniqueName = uniqueName
            self.attributes = attributes
            self.type = type
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.createdBy = createdBy
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.UpdateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("Attributes")
        public var attributes: String?
        @Named("DateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("CreatedBy")
        public var createdBy: String?

        public init(
            friendlyName: String? = nil,
            uniqueName: String? = nil,
            attributes: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: String? = nil
        ) {
            self.friendlyName = friendlyName
            self.uniqueName = uniqueName
            self.attributes = attributes
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.createdBy = createdBy
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.DeleteHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels {
    public enum Reply {}
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var channels: [Twilio.IP.Messaging.V2ServiceChannel]?
        public var meta: TwilioIPMessagingContracts.API.V2.Services.Channels.Reply.List.Meta?

        public init(channels: [Twilio.IP.Messaging.V2ServiceChannel]? = nil, meta: TwilioIPMessagingContracts.API.V2.Services.Channels.Reply.List.Meta? = nil) {
            self.channels = channels
            self.meta = meta
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `public`
        case `private`
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Reply.List {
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

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request.CreateHeaders.Values.XTwilioWebhookEnabled {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request.CreateHeaders.Values {
    public enum XTwilioWebhookEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request.CreateHeaders {
    public static var names: [String] { ["X-Twilio-Webhook-Enabled"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioWebhookEnabled: values.xTwilioWebhookEnabled)
    }

    public var values: Values { .init(xTwilioWebhookEnabled: xTwilioWebhookEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Webhook-Enabled")
        public var xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.CreateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `public`
        case `private`
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request.UpdateHeaders.Values.XTwilioWebhookEnabled {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request.UpdateHeaders.Values {
    public enum XTwilioWebhookEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request.UpdateHeaders {
    public static var names: [String] { ["X-Twilio-Webhook-Enabled"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioWebhookEnabled: values.xTwilioWebhookEnabled)
    }

    public var values: Values { .init(xTwilioWebhookEnabled: xTwilioWebhookEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Webhook-Enabled")
        public var xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.UpdateHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request.DeleteHeaders.Values.XTwilioWebhookEnabled {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request.DeleteHeaders.Values {
    public enum XTwilioWebhookEnabled: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request.DeleteHeaders {
    public static var names: [String] { ["X-Twilio-Webhook-Enabled"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xTwilioWebhookEnabled: values.xTwilioWebhookEnabled)
    }

    public var values: Values { .init(xTwilioWebhookEnabled: xTwilioWebhookEnabled) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioIPMessagingContracts.API.V2.Services.Channels.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Twilio-Webhook-Enabled")
        public var xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.DeleteHeaders.Values.XTwilioWebhookEnabled?

        public init(xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil) {
            self.xTwilioWebhookEnabled = xTwilioWebhookEnabled
        }
    }
}
