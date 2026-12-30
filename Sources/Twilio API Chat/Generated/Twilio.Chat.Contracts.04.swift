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
public import Twilio_API_Chat_Types

extension TwilioChatContracts.API.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Channels: Channels.Interface, Sendable {
        public protocol Interface {
            var invites: TwilioChatContracts.API.V1.Services.Channels.Invites { get }
            var members: TwilioChatContracts.API.V1.Services.Channels.Members { get }
            var messages: TwilioChatContracts.API.V1.Services.Channels.Messages { get }
            func list(
                serviceSid: String,
                _ query: TwilioChatContracts.API.V1.Services.Channels.Request.ListQuery
            ) async throws(Twilio.Chat.Failure) -> TwilioChatContracts.API.V1.Services.Channels.Reply.List
            func create(serviceSid: String, _ request: TwilioChatContracts.API.V1.Services.Channels.Request.Create) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1ServiceChannel
            func get(serviceSid: String, channelSid: String) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1ServiceChannel
            func update(
                serviceSid: String,
                channelSid: String,
                _ request: TwilioChatContracts.API.V1.Services.Channels.Request.Update
            ) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1ServiceChannel
            func delete(serviceSid: String, channelSid: String) async throws(Twilio.Chat.Failure)
        }
    }
}

extension TwilioChatContracts.API.V1.Services.Channels: HTTP.Interface {}

extension TwilioChatContracts.API.V1.Services.Channels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Channels"
        HTTP.Query.form(TwilioChatContracts.API.V1.Services.Channels.Request.ListQuery.self)
    }
}

extension TwilioChatContracts.API.V1.Services.Channels.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Channels"
        HTTP.Body.form(TwilioChatContracts.API.V1.Services.Channels.Request.Create.self)
    }
}

extension TwilioChatContracts.API.V1.Services.Channels.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Channels"
        \.channelSid
    }
}

extension TwilioChatContracts.API.V1.Services.Channels.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Channels"
        \.channelSid
        HTTP.Body.form(TwilioChatContracts.API.V1.Services.Channels.Request.Update.self)
    }
}

extension TwilioChatContracts.API.V1.Services.Channels.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "Channels"
        \.channelSid
    }
}

extension TwilioChatContracts.API.V1.Services.Channels {
    public enum Request {}
}

extension TwilioChatContracts.API.V1.Services.Channels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Type")
        public var type: [TwilioChatContracts.API.V1.Services.Channels.Request.ListQuery.TypeValue]?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(type: [TwilioChatContracts.API.V1.Services.Channels.Request.ListQuery.TypeValue]? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.type = type
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioChatContracts.API.V1.Services.Channels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("Attributes")
        public var attributes: String?
        @Named("Type")
        public var type: TwilioChatContracts.API.V1.Services.Channels.Request.Create.TypeValue?

        public init(friendlyName: String? = nil, uniqueName: String? = nil, attributes: String? = nil, type: TwilioChatContracts.API.V1.Services.Channels.Request.Create.TypeValue? = nil) {
            self.friendlyName = friendlyName
            self.uniqueName = uniqueName
            self.attributes = attributes
            self.type = type
        }
    }
}

extension TwilioChatContracts.API.V1.Services.Channels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("Attributes")
        public var attributes: String?

        public init(friendlyName: String? = nil, uniqueName: String? = nil, attributes: String? = nil) {
            self.friendlyName = friendlyName
            self.uniqueName = uniqueName
            self.attributes = attributes
        }
    }
}

extension TwilioChatContracts.API.V1.Services.Channels {
    public enum Reply {}
}

extension TwilioChatContracts.API.V1.Services.Channels.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var channels: [Twilio.Chat.V1ServiceChannel]?
        public var meta: TwilioChatContracts.API.V1.Services.Channels.Reply.List.Meta?

        public init(channels: [Twilio.Chat.V1ServiceChannel]? = nil, meta: TwilioChatContracts.API.V1.Services.Channels.Reply.List.Meta? = nil) {
            self.channels = channels
            self.meta = meta
        }
    }
}

extension TwilioChatContracts.API.V1.Services.Channels.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension TwilioChatContracts.API.V1.Services.Channels.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `public`
        case `private`
    }
}

extension TwilioChatContracts.API.V1.Services.Channels.Reply.List {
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

extension TwilioChatContracts.API.V1.Services.Channels.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension TwilioChatContracts.API.V1.Services.Channels.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `public`
        case `private`
    }
}
