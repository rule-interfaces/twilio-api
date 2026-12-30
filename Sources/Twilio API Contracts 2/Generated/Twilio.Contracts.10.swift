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

extension TwilioContracts2.Accounts.Recordings.AddOnResults {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Payloads: Payloads.Interface, Sendable {
        public protocol Interface {
            var data: TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Data { get }
            func get(accountSid: String, recordingSid: String, addOnResultSid: String, payloadSid: String) async throws(Twilio.Failure) -> Twilio.RecordingAddOnResultPayload
            func delete(accountSid: String, recordingSid: String, addOnResultSid: String, payloadSid: String) async throws(Twilio.Failure)
            func list(
                accountSid: String,
                recordingSid: String,
                addOnResultSid: String,
                _ query: TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Request.ListQuery
            ) async throws(Twilio.Failure) -> TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Reply.List
        }
    }
}

extension TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads: HTTP.Interface {}

extension TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Recordings"
        \.recordingSid
        "AddOnResults"
        \.addOnResultSid
        "Payloads"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "Recordings"
        \.recordingSid
        "AddOnResults"
        \.addOnResultSid
        "Payloads"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Recordings"
        \.recordingSid
        "AddOnResults"
        \.addOnResultSid
        "Payloads.json"
        HTTP.Query.form(TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Request.ListQuery.self)
    }
}

extension TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads {
    public enum Request {}
}

extension TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Request {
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

extension TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads {
    public enum Reply {}
}

extension TwilioContracts2.Accounts.Recordings.AddOnResults.Payloads.Reply {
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
        public var payloads: [Twilio.RecordingAddOnResultPayload]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            payloads: [Twilio.RecordingAddOnResultPayload]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.payloads = payloads
        }
    }
}
