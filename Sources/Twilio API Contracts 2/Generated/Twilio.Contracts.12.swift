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

extension TwilioContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recordings: Recordings.Interface, Sendable {
        public protocol Interface {
            var transcriptions: TwilioContracts2.Accounts.Recordings.Transcriptions { get }
            var addOnResults: TwilioContracts2.Accounts.Recordings.AddOnResults { get }
            func get(accountSid: String, recordingSid: String, _ query: TwilioContracts2.Accounts.Recordings.Request.GetQuery) async throws(Twilio.Failure) -> Twilio.Recording
            func delete(accountSid: String, recordingSid: String) async throws(Twilio.Failure)
            func list(accountSid: String, _ query: TwilioContracts2.Accounts.Recordings.Request.ListQuery) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Recordings.Reply.List
        }
    }
}

extension TwilioContracts2.Accounts.Recordings: HTTP.Interface {}

extension TwilioContracts2.Accounts.Recordings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Recordings.json"
        HTTP.Query.form(TwilioContracts2.Accounts.Recordings.Request.ListQuery.self)
    }
}

extension TwilioContracts2.Accounts.Recordings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Recordings"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Query.form(TwilioContracts2.Accounts.Recordings.Request.GetQuery.self)
    }
}

extension TwilioContracts2.Accounts.Recordings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "Recordings"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.Recordings {
    public enum Request {}
}

extension TwilioContracts2.Accounts.Recordings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("DateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateCreated<")
        public var dateCreated2: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("DateCreated>")
        public var dateCreated3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("CallSid")
        public var callSid: String?
        @Named("ConferenceSid")
        public var conferenceSid: String?
        @Named("IncludeSoftDeleted")
        public var includeSoftDeleted: Bool?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreated2: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreated3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            callSid: String? = nil,
            conferenceSid: String? = nil,
            includeSoftDeleted: Bool? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.dateCreated = dateCreated
            self.dateCreated2 = dateCreated2
            self.dateCreated3 = dateCreated3
            self.callSid = callSid
            self.conferenceSid = conferenceSid
            self.includeSoftDeleted = includeSoftDeleted
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts2.Accounts.Recordings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("IncludeSoftDeleted")
        public var includeSoftDeleted: Bool?

        public init(includeSoftDeleted: Bool? = nil) {
            self.includeSoftDeleted = includeSoftDeleted
        }
    }
}

extension TwilioContracts2.Accounts.Recordings {
    public enum Reply {}
}

extension TwilioContracts2.Accounts.Recordings.Reply {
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
        public var recordings: [Twilio.Recording]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            recordings: [Twilio.Recording]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.recordings = recordings
        }
    }
}
