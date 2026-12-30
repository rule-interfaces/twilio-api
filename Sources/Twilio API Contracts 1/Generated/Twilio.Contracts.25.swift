public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio
public import Twilio_API_Types

extension TwilioContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conferences: Conferences.Interface, Sendable {
        public protocol Interface {
            var recordings: TwilioContracts1.Accounts.Conferences.Recordings { get }
            var participants: TwilioContracts1.Accounts.Conferences.Participants { get }
            func get(accountSid: String, conferenceSid: String) async throws(Twilio.Failure) -> Twilio.Conference
            func update(accountSid: String, conferenceSid: String, _ request: TwilioContracts1.Accounts.Conferences.Request.Update) async throws(Twilio.Failure) -> Twilio.Conference
            func list(accountSid: String, _ query: TwilioContracts1.Accounts.Conferences.Request.ListQuery) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.Conferences.Reply.List
        }
    }
}

extension TwilioContracts1.Accounts.Conferences: HTTP.Interface {}

extension TwilioContracts1.Accounts.Conferences.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Conferences.json"
        HTTP.Query.form(TwilioContracts1.Accounts.Conferences.Request.ListQuery.self)
    }
}

extension TwilioContracts1.Accounts.Conferences.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Conferences"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.Conferences.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Conferences"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts1.Accounts.Conferences.Request.Update.self)
    }
}

extension TwilioContracts1.Accounts.Conferences {
    public enum Request {}
}

extension TwilioContracts1.Accounts.Conferences.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("DateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("DateCreated<")
        public var dateCreated2: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("DateCreated>")
        public var dateCreated3: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("DateUpdated")
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("DateUpdated<")
        public var dateUpdated2: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("DateUpdated>")
        public var dateUpdated3: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Status")
        public var status: TwilioContracts1.Accounts.Conferences.Request.ListQuery.Status?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dateCreated2: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dateCreated3: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dateUpdated2: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            dateUpdated3: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            friendlyName: String? = nil,
            status: TwilioContracts1.Accounts.Conferences.Request.ListQuery.Status? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.dateCreated = dateCreated
            self.dateCreated2 = dateCreated2
            self.dateCreated3 = dateCreated3
            self.dateUpdated = dateUpdated
            self.dateUpdated2 = dateUpdated2
            self.dateUpdated3 = dateUpdated3
            self.friendlyName = friendlyName
            self.status = status
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts1.Accounts.Conferences.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: String?
        @Named("AnnounceUrl")
        public var announceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("AnnounceMethod")
        public var announceMethod: TwilioContracts1.Accounts.Conferences.Request.Update.AnnounceMethod?

        public init(status: String? = nil, announceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, announceMethod: TwilioContracts1.Accounts.Conferences.Request.Update.AnnounceMethod? = nil) {
            self.status = status
            self.announceUrl = announceUrl
            self.announceMethod = announceMethod
        }
    }
}

extension TwilioContracts1.Accounts.Conferences {
    public enum Reply {}
}

extension TwilioContracts1.Accounts.Conferences.Reply {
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
        public var conferences: [Twilio.Conference]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            conferences: [Twilio.Conference]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.conferences = conferences
        }
    }
}

extension TwilioContracts1.Accounts.Conferences.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Conferences.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `init`
        case inProgress = "in-progress"
        case completed
    }
}

extension TwilioContracts1.Accounts.Conferences.Request.Update.AnnounceMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Conferences.Request.Update {
    public enum AnnounceMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
