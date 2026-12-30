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
public import Twilio_API_Contracts_1
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension TwilioContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var addresses: TwilioContracts1.Accounts.Addresses { get }
            var applications: TwilioContracts1.Accounts.Applications { get }
            var authorizedConnectApps: TwilioContracts1.Accounts.AuthorizedConnectApps { get }
            var availablePhoneNumbers: TwilioContracts1.Accounts.AvailablePhoneNumbers { get }
            var balance: TwilioContracts1.Accounts.Balance { get }
            var calls: TwilioContracts1.Accounts.Calls { get }
            var conferences: TwilioContracts1.Accounts.Conferences { get }
            var connectApps: TwilioContracts1.Accounts.ConnectApps { get }
            var incomingPhoneNumbers: TwilioContracts1.Accounts.IncomingPhoneNumbers { get }
            var keys: TwilioContracts1.Accounts.Keys { get }
            var messages: TwilioContracts2.Accounts.Messages { get }
            var queues: TwilioContracts2.Accounts.Queues { get }
            var signingKeys: TwilioContracts2.Accounts.SigningKeys { get }
            var notifications: TwilioContracts2.Accounts.Notifications { get }
            var outgoingCallerIds: TwilioContracts2.Accounts.OutgoingCallerIds { get }
            var recordings: TwilioContracts2.Accounts.Recordings { get }
            var sms: TwilioContracts2.Accounts.SMS { get }
            var sip: TwilioContracts2.Accounts.SIP { get }
            var transcriptions: TwilioContracts2.Accounts.Transcriptions { get }
            var usage: TwilioContracts2.Accounts.Usage { get }
            func get(accountSid: String) async throws(Twilio.Failure) -> Twilio.Account
            func update(accountSid: String, _ request: TwilioContracts.API.Accounts.Request.Update) async throws(Twilio.Failure) -> Twilio.Account
            func list(_ query: TwilioContracts.API.Accounts.Request.ListQuery) async throws(Twilio.Failure) -> TwilioContracts.API.Accounts.Reply.List
            func create(_ request: TwilioContracts.API.Accounts.Request.Create) async throws(Twilio.Failure) -> Twilio.Account
            func createToken(accountSid: String, _ request: TwilioContracts.API.Accounts.Request.CreateToken) async throws(Twilio.Failure) -> Twilio.Token
        }
    }
}

extension TwilioContracts.API.Accounts: HTTP.Interface {}

extension TwilioContracts.API.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts.json"
        HTTP.Query.form(TwilioContracts.API.Accounts.Request.ListQuery.self)
    }
}

extension TwilioContracts.API.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts.json"
        HTTP.Body.form(TwilioContracts.API.Accounts.Request.Create.self)
    }
}

extension TwilioContracts.API.Accounts.CreateToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Tokens.json"
        HTTP.Body.form(TwilioContracts.API.Accounts.Request.CreateToken.self)
    }
}

extension TwilioContracts.API.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts.API.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts.API.Accounts.Request.Update.self)
    }
}

extension TwilioContracts.API.Accounts {
    public enum Request {}
}

extension TwilioContracts.API.Accounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Status")
        public var status: TwilioContracts.API.Accounts.Request.ListQuery.Status?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(friendlyName: String? = nil, status: TwilioContracts.API.Accounts.Request.ListQuery.Status? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.friendlyName = friendlyName
            self.status = status
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts.API.Accounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?

        public init(friendlyName: String? = nil) {
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioContracts.API.Accounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateToken: Hashable, Sendable, Form.Coded {
        @Named("Ttl")
        public var ttl: Int64?

        public init(ttl: Int64? = nil) {
            self.ttl = ttl
        }
    }
}

extension TwilioContracts.API.Accounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Status")
        public var status: TwilioContracts.API.Accounts.Request.Update.Status?

        public init(friendlyName: String? = nil, status: TwilioContracts.API.Accounts.Request.Update.Status? = nil) {
            self.friendlyName = friendlyName
            self.status = status
        }
    }
}

extension TwilioContracts.API.Accounts {
    public enum Reply {}
}

extension TwilioContracts.API.Accounts.Reply {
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
        public var accounts: [Twilio.Account]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            accounts: [Twilio.Account]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.accounts = accounts
        }
    }
}

extension TwilioContracts.API.Accounts.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioContracts.API.Accounts.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case suspended
        case closed
    }
}

extension TwilioContracts.API.Accounts.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioContracts.API.Accounts.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case suspended
        case closed
    }
}

extension TwilioContracts.API.Accounts {
    public typealias Addresses = TwilioContracts1.Accounts.Addresses
}

extension TwilioContracts.API.Accounts {
    public typealias Applications = TwilioContracts1.Accounts.Applications
}

extension TwilioContracts.API.Accounts {
    public typealias AuthorizedConnectApps = TwilioContracts1.Accounts.AuthorizedConnectApps
}

extension TwilioContracts.API.Accounts {
    public typealias AvailablePhoneNumbers = TwilioContracts1.Accounts.AvailablePhoneNumbers
}

extension TwilioContracts.API.Accounts {
    public typealias Balance = TwilioContracts1.Accounts.Balance
}

extension TwilioContracts.API.Accounts {
    public typealias Calls = TwilioContracts1.Accounts.Calls
}

extension TwilioContracts.API.Accounts {
    public typealias Conferences = TwilioContracts1.Accounts.Conferences
}

extension TwilioContracts.API.Accounts {
    public typealias ConnectApps = TwilioContracts1.Accounts.ConnectApps
}

extension TwilioContracts.API.Accounts {
    public typealias IncomingPhoneNumbers = TwilioContracts1.Accounts.IncomingPhoneNumbers
}

extension TwilioContracts.API.Accounts {
    public typealias Keys = TwilioContracts1.Accounts.Keys
}

extension TwilioContracts.API.Accounts {
    public typealias Messages = TwilioContracts2.Accounts.Messages
}

extension TwilioContracts.API.Accounts {
    public typealias Queues = TwilioContracts2.Accounts.Queues
}

extension TwilioContracts.API.Accounts {
    public typealias SigningKeys = TwilioContracts2.Accounts.SigningKeys
}

extension TwilioContracts.API.Accounts {
    public typealias Notifications = TwilioContracts2.Accounts.Notifications
}

extension TwilioContracts.API.Accounts {
    public typealias OutgoingCallerIds = TwilioContracts2.Accounts.OutgoingCallerIds
}

extension TwilioContracts.API.Accounts {
    public typealias Recordings = TwilioContracts2.Accounts.Recordings
}

extension TwilioContracts.API.Accounts {
    public typealias SMS = TwilioContracts2.Accounts.SMS
}

extension TwilioContracts.API.Accounts {
    public typealias SIP = TwilioContracts2.Accounts.SIP
}

extension TwilioContracts.API.Accounts {
    public typealias Transcriptions = TwilioContracts2.Accounts.Transcriptions
}

extension TwilioContracts.API.Accounts {
    public typealias Usage = TwilioContracts2.Accounts.Usage
}
