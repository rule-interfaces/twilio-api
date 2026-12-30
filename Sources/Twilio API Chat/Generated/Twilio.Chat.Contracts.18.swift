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

extension TwilioChatContracts.API.V2.Services.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bindings: Bindings.Interface, Sendable {
        public protocol Interface {
            func list(
                serviceSid: String,
                userSid: String,
                _ query: TwilioChatContracts.API.V2.Services.Users.Bindings.Request.ListQuery
            ) async throws(Twilio.Chat.Failure) -> TwilioChatContracts.API.V2.Services.Users.Bindings.Reply.List
            func get(serviceSid: String, userSid: String, sid: String) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V2ServiceUserBinding
            func delete(serviceSid: String, userSid: String, sid: String) async throws(Twilio.Chat.Failure)
        }
    }
}

extension TwilioChatContracts.API.V2.Services.Users.Bindings: HTTP.Interface {}

extension TwilioChatContracts.API.V2.Services.Users.Bindings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "Users"
        \.userSid
        "Bindings"
        HTTP.Query.form(TwilioChatContracts.API.V2.Services.Users.Bindings.Request.ListQuery.self)
    }
}

extension TwilioChatContracts.API.V2.Services.Users.Bindings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Services"
        \.serviceSid
        "Users"
        \.userSid
        "Bindings"
        \.sid
    }
}

extension TwilioChatContracts.API.V2.Services.Users.Bindings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/Services"
        \.serviceSid
        "Users"
        \.userSid
        "Bindings"
        \.sid
    }
}

extension TwilioChatContracts.API.V2.Services.Users.Bindings {
    public enum Request {}
}

extension TwilioChatContracts.API.V2.Services.Users.Bindings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("BindingType")
        public var bindingType: [TwilioChatContracts.API.V2.Services.Users.Bindings.Request.ListQuery.BindingType]?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(bindingType: [TwilioChatContracts.API.V2.Services.Users.Bindings.Request.ListQuery.BindingType]? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.bindingType = bindingType
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioChatContracts.API.V2.Services.Users.Bindings {
    public enum Reply {}
}

extension TwilioChatContracts.API.V2.Services.Users.Bindings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var bindings: [Twilio.Chat.V2ServiceUserBinding]?
        public var meta: TwilioChatContracts.API.V2.Services.Users.Bindings.Reply.List.Meta?

        public init(bindings: [Twilio.Chat.V2ServiceUserBinding]? = nil, meta: TwilioChatContracts.API.V2.Services.Users.Bindings.Reply.List.Meta? = nil) {
            self.bindings = bindings
            self.meta = meta
        }
    }
}

extension TwilioChatContracts.API.V2.Services.Users.Bindings.Request.ListQuery.BindingType {
    public var description: String { rawValue }
}

extension TwilioChatContracts.API.V2.Services.Users.Bindings.Request.ListQuery {
    public enum BindingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case gcm
        case apn
        case fcm
    }
}

extension TwilioChatContracts.API.V2.Services.Users.Bindings.Reply.List {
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
