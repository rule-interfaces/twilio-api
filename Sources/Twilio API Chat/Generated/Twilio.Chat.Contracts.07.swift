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
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var channels: TwilioChatContracts.API.V1.Services.Users.Channels { get }
            func list(
                serviceSid: String,
                _ query: TwilioChatContracts.API.V1.Services.Users.Request.ListQuery
            ) async throws(Twilio.Chat.Failure) -> TwilioChatContracts.API.V1.Services.Users.Reply.List
            func create(serviceSid: String, _ request: TwilioChatContracts.API.V1.Services.Users.Request.Create) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1ServiceUser
            func get(serviceSid: String, userSid: String) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1ServiceUser
            func update(serviceSid: String, userSid: String, _ request: TwilioChatContracts.API.V1.Services.Users.Request.Update) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1ServiceUser
            func delete(serviceSid: String, userSid: String) async throws(Twilio.Chat.Failure)
        }
    }
}

extension TwilioChatContracts.API.V1.Services.Users: HTTP.Interface {}

extension TwilioChatContracts.API.V1.Services.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Users"
        HTTP.Query.form(TwilioChatContracts.API.V1.Services.Users.Request.ListQuery.self)
    }
}

extension TwilioChatContracts.API.V1.Services.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Users"
        HTTP.Body.form(TwilioChatContracts.API.V1.Services.Users.Request.Create.self)
    }
}

extension TwilioChatContracts.API.V1.Services.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Users"
        \.userSid
    }
}

extension TwilioChatContracts.API.V1.Services.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Users"
        \.userSid
        HTTP.Body.form(TwilioChatContracts.API.V1.Services.Users.Request.Update.self)
    }
}

extension TwilioChatContracts.API.V1.Services.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "Users"
        \.userSid
    }
}

extension TwilioChatContracts.API.V1.Services.Users {
    public enum Request {}
}

extension TwilioChatContracts.API.V1.Services.Users.Request {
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

extension TwilioChatContracts.API.V1.Services.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Identity")
        public var identity: String
        @Named("RoleSid")
        public var roleSid: String?
        @Named("Attributes")
        public var attributes: String?
        @Named("FriendlyName")
        public var friendlyName: String?

        public init(identity: String, roleSid: String? = nil, attributes: String? = nil, friendlyName: String? = nil) {
            self.identity = identity
            self.roleSid = roleSid
            self.attributes = attributes
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioChatContracts.API.V1.Services.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("RoleSid")
        public var roleSid: String?
        @Named("Attributes")
        public var attributes: String?
        @Named("FriendlyName")
        public var friendlyName: String?

        public init(roleSid: String? = nil, attributes: String? = nil, friendlyName: String? = nil) {
            self.roleSid = roleSid
            self.attributes = attributes
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioChatContracts.API.V1.Services.Users {
    public enum Reply {}
}

extension TwilioChatContracts.API.V1.Services.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var users: [Twilio.Chat.V1ServiceUser]?
        public var meta: TwilioChatContracts.API.V1.Services.Users.Reply.List.Meta?

        public init(users: [Twilio.Chat.V1ServiceUser]? = nil, meta: TwilioChatContracts.API.V1.Services.Users.Reply.List.Meta? = nil) {
            self.users = users
            self.meta = meta
        }
    }
}

extension TwilioChatContracts.API.V1.Services.Users.Reply.List {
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
