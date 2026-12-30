public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio
public import Twilio_API_Types

extension TwilioContracts2.Accounts.SIP.CredentialLists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            func get(accountSid: String, credentialListSid: String, sid: String) async throws(Twilio.Failure) -> Twilio.SipCredentialListSipCredential
            func update(
                accountSid: String,
                credentialListSid: String,
                sid: String,
                _ request: TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Request.Update
            ) async throws(Twilio.Failure) -> Twilio.SipCredentialListSipCredential
            func delete(accountSid: String, credentialListSid: String, sid: String) async throws(Twilio.Failure)
            func list(
                accountSid: String,
                credentialListSid: String,
                _ query: TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Request.ListQuery
            ) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Reply.List
            func create(
                accountSid: String,
                credentialListSid: String,
                _ request: TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Request.Create
            ) async throws(Twilio.Failure) -> Twilio.SipCredentialListSipCredential
        }
    }
}

extension TwilioContracts2.Accounts.SIP.CredentialLists.Credentials: HTTP.Interface {}

extension TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/CredentialLists"
        \.credentialListSid
        "Credentials.json"
        HTTP.Query.form(TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Request.ListQuery.self)
    }
}

extension TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/CredentialLists"
        \.credentialListSid
        "Credentials.json"
        HTTP.Body.form(TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Request.Create.self)
    }
}

extension TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/CredentialLists"
        \.credentialListSid
        "Credentials"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/CredentialLists"
        \.credentialListSid
        "Credentials"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Request.Update.self)
    }
}

extension TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "SIP/CredentialLists"
        \.credentialListSid
        "Credentials"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.SIP.CredentialLists.Credentials {
    public enum Request {}
}

extension TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Request {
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

extension TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Username")
        public var username: String
        @Named("Password")
        public var password: String

        public init(username: String, password: String) {
            self.username = username
            self.password = password
        }
    }
}

extension TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Password")
        public var password: String?

        public init(password: String? = nil) {
            self.password = password
        }
    }
}

extension TwilioContracts2.Accounts.SIP.CredentialLists.Credentials {
    public enum Reply {}
}

extension TwilioContracts2.Accounts.SIP.CredentialLists.Credentials.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var end: Int64?
        public var firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var page: Int64?
        public var pageSize: Int64?
        public var previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var start: Int64?
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var credentials: [Twilio.SipCredentialListSipCredential]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            credentials: [Twilio.SipCredentialListSipCredential]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.credentials = credentials
        }
    }
}
