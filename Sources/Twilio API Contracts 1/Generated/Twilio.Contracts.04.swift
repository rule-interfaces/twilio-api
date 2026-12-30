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
    public struct AuthorizedConnectApps: AuthorizedConnectApps.Interface, Sendable {
        public protocol Interface {
            func get(accountSid: String, connectAppSid: String) async throws(Twilio.Failure) -> Twilio.AuthorizedConnectApp
            func list(
                accountSid: String,
                _ query: TwilioContracts1.Accounts.AuthorizedConnectApps.Request.ListQuery
            ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.AuthorizedConnectApps.Reply.List
        }
    }
}

extension TwilioContracts1.Accounts.AuthorizedConnectApps: HTTP.Interface {}

extension TwilioContracts1.Accounts.AuthorizedConnectApps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "AuthorizedConnectApps"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.AuthorizedConnectApps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "AuthorizedConnectApps.json"
        HTTP.Query.form(TwilioContracts1.Accounts.AuthorizedConnectApps.Request.ListQuery.self)
    }
}

extension TwilioContracts1.Accounts.AuthorizedConnectApps {
    public enum Request {}
}

extension TwilioContracts1.Accounts.AuthorizedConnectApps.Request {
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

extension TwilioContracts1.Accounts.AuthorizedConnectApps {
    public enum Reply {}
}

extension TwilioContracts1.Accounts.AuthorizedConnectApps.Reply {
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
        public var authorizedConnectApps: [Twilio.AuthorizedConnectApp]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            authorizedConnectApps: [Twilio.AuthorizedConnectApp]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.authorizedConnectApps = authorizedConnectApps
        }
    }
}
