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
public import Twilio_API_IP_Messaging_Types

extension TwilioIPMessagingContracts.API.V1.Services.Channels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Messages: Messages.Interface, Sendable {
        public protocol Interface {
            func get(serviceSid: String, channelSid: String, sid: String) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1ServiceChannelMessage
            func update(
                serviceSid: String,
                channelSid: String,
                sid: String,
                _ request: TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Request.Update
            ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1ServiceChannelMessage
            func delete(serviceSid: String, channelSid: String, sid: String) async throws(Twilio.IP.Messaging.Failure)
            func list(
                serviceSid: String,
                channelSid: String,
                _ query: TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Request.ListQuery
            ) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Reply.List
            func create(
                serviceSid: String,
                channelSid: String,
                _ request: TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Request.Create
            ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1ServiceChannelMessage
        }
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Messages: HTTP.Interface {}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Messages"
        \.sid
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Messages"
        \.sid
        HTTP.Body.form(TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Request.Update.self)
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Messages"
        \.sid
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Messages"
        HTTP.Query.form(TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Request.ListQuery.self)
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        "Messages"
        HTTP.Body.form(TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Request.Create.self)
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Messages {
    public enum Request {}
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Body")
        public var body: String?
        @Named("Attributes")
        public var attributes: String?

        public init(body: String? = nil, attributes: String? = nil) {
            self.body = body
            self.attributes = attributes
        }
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Order")
        public var order: TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Request.ListQuery.Order?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(order: TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Request.ListQuery.Order? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.order = order
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Body")
        public var body: String
        @Named("From")
        public var from: String?
        @Named("Attributes")
        public var attributes: String?

        public init(body: String, from: String? = nil, attributes: String? = nil) {
            self.body = body
            self.from = from
            self.attributes = attributes
        }
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Messages {
    public enum Reply {}
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var messages: [Twilio.IP.Messaging.V1ServiceChannelMessage]?
        public var meta: TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Reply.List.Meta?

        public init(messages: [Twilio.IP.Messaging.V1ServiceChannelMessage]? = nil, meta: TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Reply.List.Meta? = nil) {
            self.messages = messages
            self.meta = meta
        }
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Reply.List {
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
