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
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ChannelSenders: ChannelSenders.Interface, Sendable {
        public protocol Interface {
            func list(
                serviceSid: String,
                _ query: TwilioMessagingContracts.API.V1.Services.ChannelSenders.Request.ListQuery
            ) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V1.Services.ChannelSenders.Reply.List
            func create(
                serviceSid: String,
                _ request: TwilioMessagingContracts.API.V1.Services.ChannelSenders.Request.Create
            ) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceChannelSender
            func get(serviceSid: String, sid: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceChannelSender
            func delete(serviceSid: String, sid: String) async throws(Twilio.Messaging.Failure)
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.ChannelSenders: HTTP.Interface {}

extension TwilioMessagingContracts.API.V1.Services.ChannelSenders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "ChannelSenders"
        HTTP.Query.form(TwilioMessagingContracts.API.V1.Services.ChannelSenders.Request.ListQuery.self)
    }
}

extension TwilioMessagingContracts.API.V1.Services.ChannelSenders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "ChannelSenders"
        HTTP.Body.form(TwilioMessagingContracts.API.V1.Services.ChannelSenders.Request.Create.self)
    }
}

extension TwilioMessagingContracts.API.V1.Services.ChannelSenders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "ChannelSenders"
        \.sid
    }
}

extension TwilioMessagingContracts.API.V1.Services.ChannelSenders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "ChannelSenders"
        \.sid
    }
}

extension TwilioMessagingContracts.API.V1.Services.ChannelSenders {
    public enum Request {}
}

extension TwilioMessagingContracts.API.V1.Services.ChannelSenders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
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

extension TwilioMessagingContracts.API.V1.Services.ChannelSenders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Sid")
        public var sid: String

        public init(sid: String) {
            self.sid = sid
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.ChannelSenders {
    public enum Reply {}
}

extension TwilioMessagingContracts.API.V1.Services.ChannelSenders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var senders: [Twilio.Messaging.V1ServiceChannelSender]?
        public var meta: TwilioMessagingContracts.API.V1.Services.ChannelSenders.Reply.List.Meta?

        public init(senders: [Twilio.Messaging.V1ServiceChannelSender]? = nil, meta: TwilioMessagingContracts.API.V1.Services.ChannelSenders.Reply.List.Meta? = nil) {
            self.senders = senders
            self.meta = meta
        }
    }
}

extension TwilioMessagingContracts.API.V1.Services.ChannelSenders.Reply.List {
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
