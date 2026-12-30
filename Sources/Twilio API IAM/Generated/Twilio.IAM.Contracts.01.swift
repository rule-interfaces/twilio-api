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
public import Twilio_API_IAM_Types

extension TwilioIAMContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioIAMContracts.API.V1.Keys.Request.ListQuery) async throws(Twilio.IAM.Failure) -> TwilioIAMContracts.API.V1.Keys.Reply.List
            func create(_ request: TwilioIAMContracts.API.V1.Keys.Request.Create) async throws(Twilio.IAM.Failure) -> Twilio.IAM.NewKey
            func get(sid: String) async throws(Twilio.IAM.Failure) -> Twilio.IAM.Key
            func update(sid: String, _ request: TwilioIAMContracts.API.V1.Keys.Request.Update) async throws(Twilio.IAM.Failure) -> Twilio.IAM.Key
            func delete(sid: String) async throws(Twilio.IAM.Failure)
        }
    }
}

extension TwilioIAMContracts.API.V1.Keys: HTTP.Interface {}

extension TwilioIAMContracts.API.V1.Keys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Keys"
        HTTP.Query.form(TwilioIAMContracts.API.V1.Keys.Request.ListQuery.self)
    }
}

extension TwilioIAMContracts.API.V1.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Keys"
        HTTP.Body.form(TwilioIAMContracts.API.V1.Keys.Request.Create.self)
    }
}

extension TwilioIAMContracts.API.V1.Keys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Keys"
        \.sid
    }
}

extension TwilioIAMContracts.API.V1.Keys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Keys"
        \.sid
        HTTP.Body.form(TwilioIAMContracts.API.V1.Keys.Request.Update.self)
    }
}

extension TwilioIAMContracts.API.V1.Keys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Keys"
        \.sid
    }
}

extension TwilioIAMContracts.API.V1.Keys {
    public enum Request {}
}

extension TwilioIAMContracts.API.V1.Keys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("AccountSid")
        public var accountSid: String
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(accountSid: String, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.accountSid = accountSid
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioIAMContracts.API.V1.Keys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("AccountSid")
        public var accountSid: String
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("KeyType")
        public var keyType: String?
        @Named("Policy")
        public var policy: [String: String]?

        public init(accountSid: String, friendlyName: String? = nil, keyType: String? = nil, policy: [String: String]? = nil) {
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.keyType = keyType
            self.policy = policy
        }
    }
}

extension TwilioIAMContracts.API.V1.Keys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Policy")
        public var policy: [String: String]?

        public init(friendlyName: String? = nil, policy: [String: String]? = nil) {
            self.friendlyName = friendlyName
            self.policy = policy
        }
    }
}

extension TwilioIAMContracts.API.V1.Keys {
    public enum Reply {}
}

extension TwilioIAMContracts.API.V1.Keys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var keys: [Twilio.IAM.GetKeys]?
        public var meta: TwilioIAMContracts.API.V1.Keys.Reply.List.Meta?

        public init(keys: [Twilio.IAM.GetKeys]? = nil, meta: TwilioIAMContracts.API.V1.Keys.Reply.List.Meta? = nil) {
            self.keys = keys
            self.meta = meta
        }
    }
}

extension TwilioIAMContracts.API.V1.Keys.Reply.List {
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
