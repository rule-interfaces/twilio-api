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
public import Twilio_API_Accounts_Types

extension TwilioAccountsContracts.API.V1.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AWS: AWS.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioAccountsContracts.API.V1.Credentials.AWS.Request.ListQuery) async throws(Twilio.Accounts.Failure) -> TwilioAccountsContracts.API.V1.Credentials.AWS.Reply.List
            func create(_ request: TwilioAccountsContracts.API.V1.Credentials.AWS.Request.Create) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.CredentialAws
            func get(sid: String) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.CredentialAws
            func update(sid: String, _ request: TwilioAccountsContracts.API.V1.Credentials.AWS.Request.Update) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.CredentialAws
            func delete(sid: String) async throws(Twilio.Accounts.Failure)
        }
    }
}

extension TwilioAccountsContracts.API.V1.Credentials.AWS: HTTP.Interface {}

extension TwilioAccountsContracts.API.V1.Credentials.AWS.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Credentials/AWS"
        HTTP.Query.form(TwilioAccountsContracts.API.V1.Credentials.AWS.Request.ListQuery.self)
    }
}

extension TwilioAccountsContracts.API.V1.Credentials.AWS.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Credentials/AWS"
        HTTP.Body.form(TwilioAccountsContracts.API.V1.Credentials.AWS.Request.Create.self)
    }
}

extension TwilioAccountsContracts.API.V1.Credentials.AWS.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Credentials/AWS"
        \.sid
    }
}

extension TwilioAccountsContracts.API.V1.Credentials.AWS.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Credentials/AWS"
        \.sid
        HTTP.Body.form(TwilioAccountsContracts.API.V1.Credentials.AWS.Request.Update.self)
    }
}

extension TwilioAccountsContracts.API.V1.Credentials.AWS.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Credentials/AWS"
        \.sid
    }
}

extension TwilioAccountsContracts.API.V1.Credentials.AWS {
    public enum Request {}
}

extension TwilioAccountsContracts.API.V1.Credentials.AWS.Request {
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

extension TwilioAccountsContracts.API.V1.Credentials.AWS.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Credentials")
        public var credentials: String
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("AccountSid")
        public var accountSid: String?

        public init(credentials: String, friendlyName: String? = nil, accountSid: String? = nil) {
            self.credentials = credentials
            self.friendlyName = friendlyName
            self.accountSid = accountSid
        }
    }
}

extension TwilioAccountsContracts.API.V1.Credentials.AWS.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?

        public init(friendlyName: String? = nil) {
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioAccountsContracts.API.V1.Credentials.AWS {
    public enum Reply {}
}

extension TwilioAccountsContracts.API.V1.Credentials.AWS.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var credentials: [Twilio.Accounts.CredentialAws]?
        public var meta: TwilioAccountsContracts.API.V1.Credentials.AWS.Reply.List.Meta?

        public init(credentials: [Twilio.Accounts.CredentialAws]? = nil, meta: TwilioAccountsContracts.API.V1.Credentials.AWS.Reply.List.Meta? = nil) {
            self.credentials = credentials
            self.meta = meta
        }
    }
}

extension TwilioAccountsContracts.API.V1.Credentials.AWS.Reply.List {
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
