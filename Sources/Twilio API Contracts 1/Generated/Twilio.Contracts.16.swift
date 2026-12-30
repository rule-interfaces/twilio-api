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
public import HTTP_Router_Reply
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

extension TwilioContracts1.Accounts.Calls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recordings: Recordings.Interface, Sendable {
        public protocol Interface {
            func get(accountSid: String, callSid: String, sid: String) async throws(Twilio.Failure) -> Twilio.CallRecording
            func update(accountSid: String, callSid: String, sid: String, _ request: TwilioContracts1.Accounts.Calls.Recordings.Request.Update) async throws(Twilio.Failure) -> Twilio.CallRecording
            func delete(accountSid: String, callSid: String, sid: String) async throws(Twilio.Failure)
            func list(
                accountSid: String,
                callSid: String,
                _ query: TwilioContracts1.Accounts.Calls.Recordings.Request.ListQuery
            ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.Calls.Recordings.Reply.List
            func create(
                accountSid: String,
                callSid: String,
                _ request: TwilioContracts1.Accounts.Calls.Recordings.Request.Create
            ) async throws(Twilio.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.CallRecording>
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Recordings: HTTP.Interface {}

extension TwilioContracts1.Accounts.Calls.Recordings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        \.callSid
        "Recordings.json"
        HTTP.Query.form(TwilioContracts1.Accounts.Calls.Recordings.Request.ListQuery.self)
    }
}

extension TwilioContracts1.Accounts.Calls.Recordings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        \.callSid
        "Recordings.json"
        HTTP.Body.form(TwilioContracts1.Accounts.Calls.Recordings.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Twilio.CallRecording.Codec>>, Twilio.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Twilio.CallRecording.coder)), or: Twilio.Failure.refusal)
    }
}

extension TwilioContracts1.Accounts.Calls.Recordings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        \.callSid
        "Recordings"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.Calls.Recordings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        \.callSid
        "Recordings"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts1.Accounts.Calls.Recordings.Request.Update.self)
    }
}

extension TwilioContracts1.Accounts.Calls.Recordings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        \.callSid
        "Recordings"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.Calls.Recordings {
    public enum Request {}
}

extension TwilioContracts1.Accounts.Calls.Recordings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("DateCreated")
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("DateCreated<")
        public var dateCreated2: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("DateCreated>")
        public var dateCreated3: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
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
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.dateCreated = dateCreated
            self.dateCreated2 = dateCreated2
            self.dateCreated3 = dateCreated3
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Recordings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("RecordingStatusCallbackEvent")
        public var recordingStatusCallbackEvent: [String]?
        @Named("RecordingStatusCallback")
        public var recordingStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("RecordingStatusCallbackMethod")
        public var recordingStatusCallbackMethod: TwilioContracts1.Accounts.Calls.Recordings.Request.Create.RecordingStatusCallbackMethod?
        @Named("Trim")
        public var trim: String?
        @Named("RecordingChannels")
        public var recordingChannels: String?
        @Named("RecordingTrack")
        public var recordingTrack: String?
        @Named("RecordingConfigurationId")
        public var recordingConfigurationId: String?

        public init(
            recordingStatusCallbackEvent: [String]? = nil,
            recordingStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            recordingStatusCallbackMethod: TwilioContracts1.Accounts.Calls.Recordings.Request.Create.RecordingStatusCallbackMethod? = nil,
            trim: String? = nil,
            recordingChannels: String? = nil,
            recordingTrack: String? = nil,
            recordingConfigurationId: String? = nil
        ) {
            self.recordingStatusCallbackEvent = recordingStatusCallbackEvent
            self.recordingStatusCallback = recordingStatusCallback
            self.recordingStatusCallbackMethod = recordingStatusCallbackMethod
            self.trim = trim
            self.recordingChannels = recordingChannels
            self.recordingTrack = recordingTrack
            self.recordingConfigurationId = recordingConfigurationId
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Recordings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioContracts1.Accounts.Calls.Recordings.Request.Update.Status
        @Named("PauseBehavior")
        public var pauseBehavior: String?

        public init(status: TwilioContracts1.Accounts.Calls.Recordings.Request.Update.Status, pauseBehavior: String? = nil) {
            self.status = status
            self.pauseBehavior = pauseBehavior
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Recordings {
    public enum Reply {}
}

extension TwilioContracts1.Accounts.Calls.Recordings.Reply {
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
        public var recordings: [Twilio.CallRecording]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            recordings: [Twilio.CallRecording]? = nil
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

extension TwilioContracts1.Accounts.Calls.Recordings.Request.Create.RecordingStatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Recordings.Request.Create {
    public enum RecordingStatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Calls.Recordings.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Recordings.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in-progress"
        case paused
        case stopped
        case processing
        case completed
        case absent
    }
}
