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
    public struct PublicKeys: PublicKeys.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Request.ListQuery
            ) async throws(Twilio.Accounts.Failure) -> TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Reply.List
            func create(_ request: TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Request.Create) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.CredentialPublicKey
            func get(sid: String) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.CredentialPublicKey
            func update(sid: String, _ request: TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Request.Update) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.CredentialPublicKey
            func delete(sid: String) async throws(Twilio.Accounts.Failure)
        }
    }
}

extension TwilioAccountsContracts.API.V1.Credentials.PublicKeys: HTTP.Interface {}

extension TwilioAccountsContracts.API.V1.Credentials.PublicKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Credentials/PublicKeys"
        HTTP.Query.form(TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Request.ListQuery.self)
    }
}

extension TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Credentials/PublicKeys"
        HTTP.Body.form(TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Request.Create.self)
    }
}

extension TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Credentials/PublicKeys"
        \.sid
    }
}

extension TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Credentials/PublicKeys"
        \.sid
        HTTP.Body.form(TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Request.Update.self)
    }
}

extension TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Credentials/PublicKeys"
        \.sid
    }
}

extension TwilioAccountsContracts.API.V1.Credentials.PublicKeys {
    public enum Request {}
}

extension TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Request {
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

extension TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("PublicKey")
        public var publicKey: String
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("AccountSid")
        public var accountSid: String?

        public init(publicKey: String, friendlyName: String? = nil, accountSid: String? = nil) {
            self.publicKey = publicKey
            self.friendlyName = friendlyName
            self.accountSid = accountSid
        }
    }
}

extension TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?

        public init(friendlyName: String? = nil) {
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioAccountsContracts.API.V1.Credentials.PublicKeys {
    public enum Reply {}
}

extension TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var credentials: [Twilio.Accounts.CredentialPublicKey]?
        public var meta: TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Reply.List.Meta?

        public init(credentials: [Twilio.Accounts.CredentialPublicKey]? = nil, meta: TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Reply.List.Meta? = nil) {
            self.credentials = credentials
            self.meta = meta
        }
    }
}

extension TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Reply.List {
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
