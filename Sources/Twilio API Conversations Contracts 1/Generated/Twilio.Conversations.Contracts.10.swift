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

extension TwilioConversationsContracts1.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioConversationsContracts1.V1.Credentials.Request.ListQuery) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Credentials.Reply.List
            func create(_ request: TwilioConversationsContracts1.V1.Credentials.Request.Create) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1Credential
            func get(sid: String) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1Credential
            func update(sid: String, _ request: TwilioConversationsContracts1.V1.Credentials.Request.Update) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1Credential
            func delete(sid: String) async throws(Twilio.Conversations.Failure)
        }
    }
}

extension TwilioConversationsContracts1.V1.Credentials: HTTP.Interface {}

extension TwilioConversationsContracts1.V1.Credentials.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Credentials"
        HTTP.Query.form(TwilioConversationsContracts1.V1.Credentials.Request.ListQuery.self)
    }
}

extension TwilioConversationsContracts1.V1.Credentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Credentials"
        HTTP.Body.form(TwilioConversationsContracts1.V1.Credentials.Request.Create.self)
    }
}

extension TwilioConversationsContracts1.V1.Credentials.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Credentials"
        \.sid
    }
}

extension TwilioConversationsContracts1.V1.Credentials.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Credentials"
        \.sid
        HTTP.Body.form(TwilioConversationsContracts1.V1.Credentials.Request.Update.self)
    }
}

extension TwilioConversationsContracts1.V1.Credentials.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Credentials"
        \.sid
    }
}

extension TwilioConversationsContracts1.V1.Credentials {
    public enum Request {}
}

extension TwilioConversationsContracts1.V1.Credentials.Request {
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

extension TwilioConversationsContracts1.V1.Credentials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Type")
        public var type: TwilioConversationsContracts1.V1.Credentials.Request.Create.TypeValue
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Certificate")
        public var certificate: String?
        @Named("PrivateKey")
        public var privateKey: String?
        @Named("Sandbox")
        public var sandbox: Bool?
        @Named("ApiKey")
        public var apiKey: String?
        @Named("Secret")
        public var secret: String?

        public init(
            type: TwilioConversationsContracts1.V1.Credentials.Request.Create.TypeValue,
            friendlyName: String? = nil,
            certificate: String? = nil,
            privateKey: String? = nil,
            sandbox: Bool? = nil,
            apiKey: String? = nil,
            secret: String? = nil
        ) {
            self.type = type
            self.friendlyName = friendlyName
            self.certificate = certificate
            self.privateKey = privateKey
            self.sandbox = sandbox
            self.apiKey = apiKey
            self.secret = secret
        }
    }
}

extension TwilioConversationsContracts1.V1.Credentials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Type")
        public var type: TwilioConversationsContracts1.V1.Credentials.Request.Update.TypeValue?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Certificate")
        public var certificate: String?
        @Named("PrivateKey")
        public var privateKey: String?
        @Named("Sandbox")
        public var sandbox: Bool?
        @Named("ApiKey")
        public var apiKey: String?
        @Named("Secret")
        public var secret: String?

        public init(
            type: TwilioConversationsContracts1.V1.Credentials.Request.Update.TypeValue? = nil,
            friendlyName: String? = nil,
            certificate: String? = nil,
            privateKey: String? = nil,
            sandbox: Bool? = nil,
            apiKey: String? = nil,
            secret: String? = nil
        ) {
            self.type = type
            self.friendlyName = friendlyName
            self.certificate = certificate
            self.privateKey = privateKey
            self.sandbox = sandbox
            self.apiKey = apiKey
            self.secret = secret
        }
    }
}

extension TwilioConversationsContracts1.V1.Credentials {
    public enum Reply {}
}

extension TwilioConversationsContracts1.V1.Credentials.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var credentials: [Twilio.Conversations.V1Credential]?
        public var meta: TwilioConversationsContracts1.V1.Credentials.Reply.List.Meta?

        public init(credentials: [Twilio.Conversations.V1Credential]? = nil, meta: TwilioConversationsContracts1.V1.Credentials.Reply.List.Meta? = nil) {
            self.credentials = credentials
            self.meta = meta
        }
    }
}

extension TwilioConversationsContracts1.V1.Credentials.Reply.List {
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

extension TwilioConversationsContracts1.V1.Credentials.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Credentials.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case apn
        case gcm
        case fcm
    }
}

extension TwilioConversationsContracts1.V1.Credentials.Request.Update.TypeValue {
    public var description: String { rawValue }
}

extension TwilioConversationsContracts1.V1.Credentials.Request.Update {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case apn
        case gcm
        case fcm
    }
}
