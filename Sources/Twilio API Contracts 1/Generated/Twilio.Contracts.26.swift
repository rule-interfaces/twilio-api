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

extension TwilioContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectApps: ConnectApps.Interface, Sendable {
        public protocol Interface {
            func get(accountSid: String, sid: String) async throws(Twilio.Failure) -> Twilio.ConnectApp
            func update(accountSid: String, sid: String, _ request: TwilioContracts1.Accounts.ConnectApps.Request.Update) async throws(Twilio.Failure) -> Twilio.ConnectApp
            func delete(accountSid: String, sid: String) async throws(Twilio.Failure)
            func list(accountSid: String, _ query: TwilioContracts1.Accounts.ConnectApps.Request.ListQuery) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.ConnectApps.Reply.List
        }
    }
}

extension TwilioContracts1.Accounts.ConnectApps: HTTP.Interface {}

extension TwilioContracts1.Accounts.ConnectApps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "ConnectApps"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.ConnectApps.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "ConnectApps"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts1.Accounts.ConnectApps.Request.Update.self)
    }
}

extension TwilioContracts1.Accounts.ConnectApps.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "ConnectApps"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.ConnectApps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "ConnectApps.json"
        HTTP.Query.form(TwilioContracts1.Accounts.ConnectApps.Request.ListQuery.self)
    }
}

extension TwilioContracts1.Accounts.ConnectApps {
    public enum Request {}
}

extension TwilioContracts1.Accounts.ConnectApps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("AuthorizeRedirectUrl")
        public var authorizeRedirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("CompanyName")
        public var companyName: String?
        @Named("DeauthorizeCallbackMethod")
        public var deauthorizeCallbackMethod: TwilioContracts1.Accounts.ConnectApps.Request.Update.DeauthorizeCallbackMethod?
        @Named("DeauthorizeCallbackUrl")
        public var deauthorizeCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Description")
        public var description: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("HomepageUrl")
        public var homepageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Permissions")
        public var permissions: [TwilioContracts1.Accounts.ConnectApps.Request.Update.Permissions]?

        public init(
            authorizeRedirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            companyName: String? = nil,
            deauthorizeCallbackMethod: TwilioContracts1.Accounts.ConnectApps.Request.Update.DeauthorizeCallbackMethod? = nil,
            deauthorizeCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            description: String? = nil,
            friendlyName: String? = nil,
            homepageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            permissions: [TwilioContracts1.Accounts.ConnectApps.Request.Update.Permissions]? = nil
        ) {
            self.authorizeRedirectUrl = authorizeRedirectUrl
            self.companyName = companyName
            self.deauthorizeCallbackMethod = deauthorizeCallbackMethod
            self.deauthorizeCallbackUrl = deauthorizeCallbackUrl
            self.description = description
            self.friendlyName = friendlyName
            self.homepageUrl = homepageUrl
            self.permissions = permissions
        }
    }
}

extension TwilioContracts1.Accounts.ConnectApps.Request {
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

extension TwilioContracts1.Accounts.ConnectApps {
    public enum Reply {}
}

extension TwilioContracts1.Accounts.ConnectApps.Reply {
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
        public var connectApps: [Twilio.ConnectApp]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            connectApps: [Twilio.ConnectApp]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.connectApps = connectApps
        }
    }
}

extension TwilioContracts1.Accounts.ConnectApps.Request.Update.DeauthorizeCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.ConnectApps.Request.Update.Permissions {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.ConnectApps.Request.Update {
    public enum DeauthorizeCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.ConnectApps.Request.Update {
    public enum Permissions: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case getAll = "get-all"
        case postAll = "post-all"
    }
}
