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
public import Twilio_API_Conversations_Types

extension TwilioConversationsContracts1.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            func list(
                chatServiceSid: String,
                _ query: TwilioConversationsContracts1.V1.Services.Roles.Request.ListQuery
            ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.Roles.Reply.List
            func create(
                chatServiceSid: String,
                _ request: TwilioConversationsContracts1.V1.Services.Roles.Request.Create
            ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceRole
            func get(chatServiceSid: String, sid: String) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceRole
            func update(
                chatServiceSid: String,
                sid: String,
                _ request: TwilioConversationsContracts1.V1.Services.Roles.Request.Update
            ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceRole
            func delete(chatServiceSid: String, sid: String) async throws(Twilio.Conversations.Failure)
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Roles: HTTP.Interface {}

extension TwilioConversationsContracts1.V1.Services.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Roles"
        HTTP.Query.form(TwilioConversationsContracts1.V1.Services.Roles.Request.ListQuery.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Roles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.chatServiceSid
        "Roles"
        HTTP.Body.form(TwilioConversationsContracts1.V1.Services.Roles.Request.Create.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Roles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.chatServiceSid
        "Roles"
        \.sid
    }
}

extension TwilioConversationsContracts1.V1.Services.Roles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.chatServiceSid
        "Roles"
        \.sid
        HTTP.Body.form(TwilioConversationsContracts1.V1.Services.Roles.Request.Update.self)
    }
}

extension TwilioConversationsContracts1.V1.Services.Roles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.chatServiceSid
        "Roles"
        \.sid
    }
}

extension TwilioConversationsContracts1.V1.Services.Roles {
    public enum Request {}
}

extension TwilioConversationsContracts1.V1.Services.Roles.Request {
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

extension TwilioConversationsContracts1.V1.Services.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("Type")
        public var type: TwilioConversationsContracts1.V1.Services.Roles.Request.Create.TypeValue
        @Named("Permission")
        public var permission: [String]

        public init(friendlyName: String, type: TwilioConversationsContracts1.V1.Services.Roles.Request.Create.TypeValue, permission: [String]) {
            self.friendlyName = friendlyName
            self.type = type
            self.permission = permission
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Permission")
        public var permission: [String]

        public init(permission: [String]) {
            self.permission = permission
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Roles {
    public enum Reply {}
}

extension TwilioConversationsContracts1.V1.Services.Roles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var roles: [Twilio.Conversations.V1ServiceRole]?
        public var meta: TwilioConversationsContracts1.V1.Services.Roles.Reply.List.Meta?

        public init(roles: [Twilio.Conversations.V1ServiceRole]? = nil, meta: TwilioConversationsContracts1.V1.Services.Roles.Reply.List.Meta? = nil) {
            self.roles = roles
            self.meta = meta
        }
    }
}

extension TwilioConversationsContracts1.V1.Services.Roles.Reply.List {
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

extension TwilioConversationsContracts1.V1.Services.Roles.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Services.Roles.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case conversation
        case service
    }
}
