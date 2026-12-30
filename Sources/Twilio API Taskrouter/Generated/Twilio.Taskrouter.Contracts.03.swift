public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Taskrouter_Types

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reservations: Reservations.Interface, Sendable {
        public protocol Interface {
            func list(
                workspaceSid: String,
                taskSid: String,
                _ query: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.ListQuery
            ) async throws(Twilio.Taskrouter.Failure)
                -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.ListHeaders, TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.List>
            func get(
                workspaceSid: String,
                taskSid: String,
                sid: String
            ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceTaskReservation>
            func update(
                workspaceSid: String,
                taskSid: String,
                sid: String,
                _ headers: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.UpdateHeaders,
                _ request: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update
            ) async throws(Twilio.Taskrouter.Failure)
                -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.UpdateHeaders, Twilio.Taskrouter.WorkspaceTaskReservation>
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations: HTTP.Interface {}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Workspaces"
        \.workspaceSid
        "Tasks"
        \.taskSid
        "Reservations"
        HTTP.Query.form(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.ListHeaders>,
                HTTP.Reply.JSON<TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.List.Codec>
            >,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.ListHeaders.self),
                HTTP.Reply.JSON(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.List.coder)
            ),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Workspaces"
        \.workspaceSid
        "Tasks"
        \.taskSid
        "Reservations"
        \.sid
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.GetHeaders>,
                HTTP.Reply.JSON<Twilio.Taskrouter.WorkspaceTaskReservation.Codec>
            >,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.GetHeaders.self),
                HTTP.Reply.JSON(Twilio.Taskrouter.WorkspaceTaskReservation.coder)
            ),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Workspaces"
        \.workspaceSid
        "Tasks"
        \.taskSid
        "Reservations"
        \.sid
        HTTP.Header.record(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.UpdateHeaders.self)
        HTTP.Body.form(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Twilio.Taskrouter.WorkspaceTaskReservation.Codec>
            >,
            Twilio.Taskrouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Twilio.Taskrouter.WorkspaceTaskReservation.coder)
            ),
            or: Twilio.Taskrouter.Failure.refusal
        )
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations {
    public enum Request {}
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("ReservationStatus")
        public var reservationStatus: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.ListQuery.ReservationStatus?
        @Named("WorkerSid")
        public var workerSid: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            reservationStatus: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.ListQuery.ReservationStatus? = nil,
            workerSid: String? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.reservationStatus = reservationStatus
            self.workerSid = workerSid
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("ReservationStatus")
        public var reservationStatus: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.ReservationStatus?
        @Named("WorkerActivitySid")
        public var workerActivitySid: String?
        @Named("Instruction")
        public var instruction: String?
        @Named("DequeuePostWorkActivitySid")
        public var dequeuePostWorkActivitySid: String?
        @Named("DequeueFrom")
        public var dequeueFrom: String?
        @Named("DequeueRecord")
        public var dequeueRecord: String?
        @Named("DequeueTimeout")
        public var dequeueTimeout: Int64?
        @Named("DequeueTo")
        public var dequeueTo: String?
        @Named("DequeueStatusCallbackUrl")
        public var dequeueStatusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("CallFrom")
        public var callFrom: String?
        @Named("CallRecord")
        public var callRecord: String?
        @Named("CallTimeout")
        public var callTimeout: Int64?
        @Named("CallTo")
        public var callTo: String?
        @Named("CallUrl")
        public var callUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("CallStatusCallbackUrl")
        public var callStatusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("CallAccept")
        public var callAccept: Bool?
        @Named("RedirectCallSid")
        public var redirectCallSid: String?
        @Named("RedirectAccept")
        public var redirectAccept: Bool?
        @Named("RedirectUrl")
        public var redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("To")
        public var to: String?
        @Named("From")
        public var from: String?
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.StatusCallbackMethod?
        @Named("StatusCallbackEvent")
        public var statusCallbackEvent: [TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.StatusCallbackEvent]?
        @Named("Timeout")
        public var timeout: Int64?
        @Named("Record")
        public var record: Bool?
        @Named("Muted")
        public var muted: Bool?
        @Named("Beep")
        public var beep: String?
        @Named("StartConferenceOnEnter")
        public var startConferenceOnEnter: Bool?
        @Named("EndConferenceOnExit")
        public var endConferenceOnExit: Bool?
        @Named("WaitUrl")
        public var waitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("WaitMethod")
        public var waitMethod: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.WaitMethod?
        @Named("EarlyMedia")
        public var earlyMedia: Bool?
        @Named("MaxParticipants")
        public var maxParticipants: Int64?
        @Named("ConferenceStatusCallback")
        public var conferenceStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("ConferenceStatusCallbackMethod")
        public var conferenceStatusCallbackMethod: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.ConferenceStatusCallbackMethod?
        @Named("ConferenceStatusCallbackEvent")
        public var conferenceStatusCallbackEvent: [TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.ConferenceStatusCallbackEvent]?
        @Named("ConferenceRecord")
        public var conferenceRecord: String?
        @Named("ConferenceTrim")
        public var conferenceTrim: String?
        @Named("RecordingChannels")
        public var recordingChannels: String?
        @Named("RecordingStatusCallback")
        public var recordingStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("RecordingStatusCallbackMethod")
        public var recordingStatusCallbackMethod: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.RecordingStatusCallbackMethod?
        @Named("ConferenceRecordingStatusCallback")
        public var conferenceRecordingStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("ConferenceRecordingStatusCallbackMethod")
        public var conferenceRecordingStatusCallbackMethod: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.ConferenceRecordingStatusCallbackMethod?
        @Named("Region")
        public var region: String?
        @Named("SipAuthUsername")
        public var sipAuthUsername: String?
        @Named("SipAuthPassword")
        public var sipAuthPassword: String?
        @Named("DequeueStatusCallbackEvent")
        public var dequeueStatusCallbackEvent: [String]?
        @Named("PostWorkActivitySid")
        public var postWorkActivitySid: String?
        @Named("SupervisorMode")
        public var supervisorMode: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.SupervisorMode?
        @Named("Supervisor")
        public var supervisor: String?
        @Named("EndConferenceOnCustomerExit")
        public var endConferenceOnCustomerExit: Bool?
        @Named("BeepOnCustomerEntrance")
        public var beepOnCustomerEntrance: Bool?
        @Named("JitterBufferSize")
        public var jitterBufferSize: String?

        @inline(never)
        public init(
            reservationStatus: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.ReservationStatus? = nil,
            workerActivitySid: String? = nil,
            instruction: String? = nil,
            dequeuePostWorkActivitySid: String? = nil,
            dequeueFrom: String? = nil,
            dequeueRecord: String? = nil,
            dequeueTimeout: Int64? = nil,
            dequeueTo: String? = nil,
            dequeueStatusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            callFrom: String? = nil,
            callRecord: String? = nil,
            callTimeout: Int64? = nil,
            callTo: String? = nil,
            callUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            callStatusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            callAccept: Bool? = nil,
            redirectCallSid: String? = nil,
            redirectAccept: Bool? = nil,
            redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            to: String? = nil,
            from: String? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.StatusCallbackMethod? = nil,
            statusCallbackEvent: [TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.StatusCallbackEvent]? = nil,
            timeout: Int64? = nil,
            record: Bool? = nil,
            muted: Bool? = nil,
            beep: String? = nil,
            startConferenceOnEnter: Bool? = nil,
            endConferenceOnExit: Bool? = nil,
            waitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            waitMethod: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.WaitMethod? = nil,
            earlyMedia: Bool? = nil,
            maxParticipants: Int64? = nil,
            conferenceStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            conferenceStatusCallbackMethod: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.ConferenceStatusCallbackMethod? = nil,
            conferenceStatusCallbackEvent: [TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.ConferenceStatusCallbackEvent]? = nil,
            conferenceRecord: String? = nil,
            conferenceTrim: String? = nil,
            recordingChannels: String? = nil,
            recordingStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            recordingStatusCallbackMethod: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.RecordingStatusCallbackMethod? = nil,
            conferenceRecordingStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            conferenceRecordingStatusCallbackMethod: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.ConferenceRecordingStatusCallbackMethod? = nil,
            region: String? = nil,
            sipAuthUsername: String? = nil,
            sipAuthPassword: String? = nil,
            dequeueStatusCallbackEvent: [String]? = nil,
            postWorkActivitySid: String? = nil,
            supervisorMode: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.SupervisorMode? = nil,
            supervisor: String? = nil,
            endConferenceOnCustomerExit: Bool? = nil,
            beepOnCustomerEntrance: Bool? = nil,
            jitterBufferSize: String? = nil
        ) {
            self.reservationStatus = reservationStatus
            self.workerActivitySid = workerActivitySid
            self.instruction = instruction
            self.dequeuePostWorkActivitySid = dequeuePostWorkActivitySid
            self.dequeueFrom = dequeueFrom
            self.dequeueRecord = dequeueRecord
            self.dequeueTimeout = dequeueTimeout
            self.dequeueTo = dequeueTo
            self.dequeueStatusCallbackUrl = dequeueStatusCallbackUrl
            self.callFrom = callFrom
            self.callRecord = callRecord
            self.callTimeout = callTimeout
            self.callTo = callTo
            self.callUrl = callUrl
            self.callStatusCallbackUrl = callStatusCallbackUrl
            self.callAccept = callAccept
            self.redirectCallSid = redirectCallSid
            self.redirectAccept = redirectAccept
            self.redirectUrl = redirectUrl
            self.to = to
            self.from = from
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.statusCallbackEvent = statusCallbackEvent
            self.timeout = timeout
            self.record = record
            self.muted = muted
            self.beep = beep
            self.startConferenceOnEnter = startConferenceOnEnter
            self.endConferenceOnExit = endConferenceOnExit
            self.waitUrl = waitUrl
            self.waitMethod = waitMethod
            self.earlyMedia = earlyMedia
            self.maxParticipants = maxParticipants
            self.conferenceStatusCallback = conferenceStatusCallback
            self.conferenceStatusCallbackMethod = conferenceStatusCallbackMethod
            self.conferenceStatusCallbackEvent = conferenceStatusCallbackEvent
            self.conferenceRecord = conferenceRecord
            self.conferenceTrim = conferenceTrim
            self.recordingChannels = recordingChannels
            self.recordingStatusCallback = recordingStatusCallback
            self.recordingStatusCallbackMethod = recordingStatusCallbackMethod
            self.conferenceRecordingStatusCallback = conferenceRecordingStatusCallback
            self.conferenceRecordingStatusCallbackMethod = conferenceRecordingStatusCallbackMethod
            self.region = region
            self.sipAuthUsername = sipAuthUsername
            self.sipAuthPassword = sipAuthPassword
            self.dequeueStatusCallbackEvent = dequeueStatusCallbackEvent
            self.postWorkActivitySid = postWorkActivitySid
            self.supervisorMode = supervisorMode
            self.supervisor = supervisor
            self.endConferenceOnCustomerExit = endConferenceOnCustomerExit
            self.beepOnCustomerEntrance = beepOnCustomerEntrance
            self.jitterBufferSize = jitterBufferSize
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations {
    public enum Reply {}
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?
        public var xRateLimitLimit: String?
        public var xRateLimitRemaining: String?
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var reservations: [Twilio.Taskrouter.WorkspaceTaskReservation]?
        public var meta: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.List.Meta?

        public init(reservations: [Twilio.Taskrouter.WorkspaceTaskReservation]? = nil, meta: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.List.Meta? = nil) {
            self.reservations = reservations
            self.meta = meta
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var etag: String?
        public var xRateLimitLimit: String?
        public var xRateLimitRemaining: String?
        public var xRateLimitConfig: String?

        public init(etag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.etag = etag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var eTag: String?
        public var xRateLimitLimit: String?
        public var xRateLimitRemaining: String?
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.ListQuery.ReservationStatus {
    public var description: String { rawValue }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.ListQuery {
    public enum ReservationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case accepted
        case rejected
        case timeout
        case canceled
        case rescinded
        case wrapping
        case completed
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.ListHeaders {
    public static var names: [String] { ["ETag", "X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(eTag: eTag, xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?
        @Named("X-Rate-Limit-Limit")
        public var xRateLimitLimit: String?
        @Named("X-Rate-Limit-Remaining")
        public var xRateLimitRemaining: String?
        @Named("X-Rate-Limit-Config")
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.List {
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

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.GetHeaders {
    public static var names: [String] { ["Etag", "X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(etag: values.etag, xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(etag: etag, xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Etag")
        public var etag: String?
        @Named("X-Rate-Limit-Limit")
        public var xRateLimitLimit: String?
        @Named("X-Rate-Limit-Remaining")
        public var xRateLimitRemaining: String?
        @Named("X-Rate-Limit-Config")
        public var xRateLimitConfig: String?

        public init(etag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.etag = etag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.UpdateHeaders {
    public static var names: [String] { ["If-Match"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(ifMatch: values.ifMatch)
    }

    public var values: Values { .init(ifMatch: ifMatch) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("If-Match")
        public var ifMatch: String?

        public init(ifMatch: String? = nil) {
            self.ifMatch = ifMatch
        }
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.ReservationStatus {
    public var description: String { rawValue }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.StatusCallbackEvent {
    public var description: String { rawValue }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.WaitMethod {
    public var description: String { rawValue }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.ConferenceStatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.ConferenceStatusCallbackEvent {
    public var description: String { rawValue }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.RecordingStatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.ConferenceRecordingStatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update.SupervisorMode {
    public var description: String { rawValue }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update {
    public enum ReservationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case accepted
        case rejected
        case timeout
        case canceled
        case rescinded
        case wrapping
        case completed
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update {
    public enum StatusCallbackEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case initiated
        case ringing
        case answered
        case completed
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update {
    public enum WaitMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update {
    public enum ConferenceStatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update {
    public enum ConferenceStatusCallbackEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case start
        case end
        case join
        case leave
        case mute
        case hold
        case speaker
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update {
    public enum RecordingStatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update {
    public enum ConferenceRecordingStatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Request.Update {
    public enum SupervisorMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case monitor
        case whisper
        case barge
    }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.UpdateHeaders {
    public static var names: [String] { ["ETag", "X-Rate-Limit-Limit", "X-Rate-Limit-Remaining", "X-Rate-Limit-Config"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(eTag: values.eTag, xRateLimitLimit: values.xRateLimitLimit, xRateLimitRemaining: values.xRateLimitRemaining, xRateLimitConfig: values.xRateLimitConfig)
    }

    public var values: Values { .init(eTag: eTag, xRateLimitLimit: xRateLimitLimit, xRateLimitRemaining: xRateLimitRemaining, xRateLimitConfig: xRateLimitConfig) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reservations.Reply.UpdateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("ETag")
        public var eTag: String?
        @Named("X-Rate-Limit-Limit")
        public var xRateLimitLimit: String?
        @Named("X-Rate-Limit-Remaining")
        public var xRateLimitRemaining: String?
        @Named("X-Rate-Limit-Config")
        public var xRateLimitConfig: String?

        public init(eTag: String? = nil, xRateLimitLimit: String? = nil, xRateLimitRemaining: String? = nil, xRateLimitConfig: String? = nil) {
            self.eTag = eTag
            self.xRateLimitLimit = xRateLimitLimit
            self.xRateLimitRemaining = xRateLimitRemaining
            self.xRateLimitConfig = xRateLimitConfig
        }
    }
}
