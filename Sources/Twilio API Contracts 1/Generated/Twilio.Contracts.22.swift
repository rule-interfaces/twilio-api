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
    public struct Calls: Calls.Interface, Sendable {
        public protocol Interface {
            var events: TwilioContracts1.Accounts.Calls.Events { get }
            var notifications: TwilioContracts1.Accounts.Calls.Notifications { get }
            var recordings: TwilioContracts1.Accounts.Calls.Recordings { get }
            var payments: TwilioContracts1.Accounts.Calls.Payments { get }
            var transcriptions: TwilioContracts1.Accounts.Calls.Transcriptions { get }
            var siprec: TwilioContracts1.Accounts.Calls.Siprec { get }
            var streams: TwilioContracts1.Accounts.Calls.Streams { get }
            var userDefinedMessageSubscriptions: TwilioContracts1.Accounts.Calls.UserDefinedMessageSubscriptions { get }
            func get(accountSid: String, callSid: String) async throws(Twilio.Failure) -> Twilio.Call
            func update(accountSid: String, callSid: String, _ request: TwilioContracts1.Accounts.Calls.Request.Update) async throws(Twilio.Failure) -> Twilio.Call
            func delete(accountSid: String, callSid: String) async throws(Twilio.Failure)
            func list(accountSid: String, _ query: TwilioContracts1.Accounts.Calls.Request.ListQuery) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.Calls.Reply.List
            func create(accountSid: String, _ request: TwilioContracts1.Accounts.Calls.Request.Create) async throws(Twilio.Failure) -> Twilio.Call
            func createUserDefinedMessage(
                accountSid: String,
                callSid: String,
                _ request: TwilioContracts1.Accounts.Calls.Request.CreateUserDefinedMessage
            ) async throws(Twilio.Failure) -> Twilio.CallUserDefinedMessage
        }
    }
}

extension TwilioContracts1.Accounts.Calls: HTTP.Interface {}

extension TwilioContracts1.Accounts.Calls.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Calls.json"
        HTTP.Query.form(TwilioContracts1.Accounts.Calls.Request.ListQuery.self)
    }
}

extension TwilioContracts1.Accounts.Calls.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Calls.json"
        HTTP.Body.form(TwilioContracts1.Accounts.Calls.Request.Create.self)
    }
}

extension TwilioContracts1.Accounts.Calls.CreateUserDefinedMessage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        \.callSid
        "UserDefinedMessages.json"
        HTTP.Body.form(TwilioContracts1.Accounts.Calls.Request.CreateUserDefinedMessage.self)
    }
}

extension TwilioContracts1.Accounts.Calls.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.Calls.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts1.Accounts.Calls.Request.Update.self)
    }
}

extension TwilioContracts1.Accounts.Calls.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "Calls"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.Calls {
    public enum Request {}
}

extension TwilioContracts1.Accounts.Calls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("To")
        public var to: String?
        @Named("From")
        public var from: String?
        @Named("ParentCallSid")
        public var parentCallSid: String?
        @Named("Status")
        public var status: TwilioContracts1.Accounts.Calls.Request.ListQuery.Status?
        @Named("StartTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("StartTime<")
        public var startTime2: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("StartTime>")
        public var startTime3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("EndTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("EndTime<")
        public var endTime2: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("EndTime>")
        public var endTime3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            to: String? = nil,
            from: String? = nil,
            parentCallSid: String? = nil,
            status: TwilioContracts1.Accounts.Calls.Request.ListQuery.Status? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startTime2: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startTime3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime2: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.to = to
            self.from = from
            self.parentCallSid = parentCallSid
            self.status = status
            self.startTime = startTime
            self.startTime2 = startTime2
            self.startTime3 = startTime3
            self.endTime = endTime
            self.endTime2 = endTime2
            self.endTime3 = endTime3
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("To")
        public var to: String
        @Named("From")
        public var from: String
        @Named("Method")
        public var method: TwilioContracts1.Accounts.Calls.Request.Create.Method?
        @Named("FallbackUrl")
        public var fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("FallbackMethod")
        public var fallbackMethod: TwilioContracts1.Accounts.Calls.Request.Create.FallbackMethod?
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackEvent")
        public var statusCallbackEvent: [String]?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioContracts1.Accounts.Calls.Request.Create.StatusCallbackMethod?
        @Named("SendDigits")
        public var sendDigits: String?
        @Named("Timeout")
        public var timeout: Int64?
        @Named("Record")
        public var record: Bool?
        @Named("RecordingChannels")
        public var recordingChannels: String?
        @Named("RecordingStatusCallback")
        public var recordingStatusCallback: String?
        @Named("RecordingStatusCallbackMethod")
        public var recordingStatusCallbackMethod: TwilioContracts1.Accounts.Calls.Request.Create.RecordingStatusCallbackMethod?
        @Named("RecordingConfigurationId")
        public var recordingConfigurationId: String?
        @Named("SipAuthUsername")
        public var sipAuthUsername: String?
        @Named("SipAuthPassword")
        public var sipAuthPassword: String?
        @Named("MachineDetection")
        public var machineDetection: String?
        @Named("MachineDetectionTimeout")
        public var machineDetectionTimeout: Int64?
        @Named("RecordingStatusCallbackEvent")
        public var recordingStatusCallbackEvent: [String]?
        @Named("Trim")
        public var trim: String?
        @Named("CallerId")
        public var callerId: String?
        @Named("CallerDisplayName")
        public var callerDisplayName: String?
        @Named("MachineDetectionSpeechThreshold")
        public var machineDetectionSpeechThreshold: Int64?
        @Named("MachineDetectionSpeechEndThreshold")
        public var machineDetectionSpeechEndThreshold: Int64?
        @Named("MachineDetectionSilenceTimeout")
        public var machineDetectionSilenceTimeout: Int64?
        @Named("AsyncAmd")
        public var asyncAmd: String?
        @Named("AsyncAmdStatusCallback")
        public var asyncAmdStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("AsyncAmdStatusCallbackMethod")
        public var asyncAmdStatusCallbackMethod: TwilioContracts1.Accounts.Calls.Request.Create.AsyncAmdStatusCallbackMethod?
        @Named("Passports")
        public var passports: String?
        @Named("Byoc")
        public var byoc: String?
        @Named("CallReason")
        public var callReason: String?
        @Named("CallToken")
        public var callToken: String?
        @Named("RecordingTrack")
        public var recordingTrack: String?
        @Named("TimeLimit")
        public var timeLimit: Int64?
        @Named("ClientNotificationUrl")
        public var clientNotificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Url")
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Twiml")
        public var twiml: String?
        @Named("ApplicationSid")
        public var applicationSid: String?

        @inline(never)
        public init(
            to: String,
            from: String,
            method: TwilioContracts1.Accounts.Calls.Request.Create.Method? = nil,
            fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            fallbackMethod: TwilioContracts1.Accounts.Calls.Request.Create.FallbackMethod? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackEvent: [String]? = nil,
            statusCallbackMethod: TwilioContracts1.Accounts.Calls.Request.Create.StatusCallbackMethod? = nil,
            sendDigits: String? = nil,
            timeout: Int64? = nil,
            record: Bool? = nil,
            recordingChannels: String? = nil,
            recordingStatusCallback: String? = nil,
            recordingStatusCallbackMethod: TwilioContracts1.Accounts.Calls.Request.Create.RecordingStatusCallbackMethod? = nil,
            recordingConfigurationId: String? = nil,
            sipAuthUsername: String? = nil,
            sipAuthPassword: String? = nil,
            machineDetection: String? = nil,
            machineDetectionTimeout: Int64? = nil,
            recordingStatusCallbackEvent: [String]? = nil,
            trim: String? = nil,
            callerId: String? = nil,
            callerDisplayName: String? = nil,
            machineDetectionSpeechThreshold: Int64? = nil,
            machineDetectionSpeechEndThreshold: Int64? = nil,
            machineDetectionSilenceTimeout: Int64? = nil,
            asyncAmd: String? = nil,
            asyncAmdStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            asyncAmdStatusCallbackMethod: TwilioContracts1.Accounts.Calls.Request.Create.AsyncAmdStatusCallbackMethod? = nil,
            passports: String? = nil,
            byoc: String? = nil,
            callReason: String? = nil,
            callToken: String? = nil,
            recordingTrack: String? = nil,
            timeLimit: Int64? = nil,
            clientNotificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            twiml: String? = nil,
            applicationSid: String? = nil
        ) {
            self.to = to
            self.from = from
            self.method = method
            self.fallbackUrl = fallbackUrl
            self.fallbackMethod = fallbackMethod
            self.statusCallback = statusCallback
            self.statusCallbackEvent = statusCallbackEvent
            self.statusCallbackMethod = statusCallbackMethod
            self.sendDigits = sendDigits
            self.timeout = timeout
            self.record = record
            self.recordingChannels = recordingChannels
            self.recordingStatusCallback = recordingStatusCallback
            self.recordingStatusCallbackMethod = recordingStatusCallbackMethod
            self.recordingConfigurationId = recordingConfigurationId
            self.sipAuthUsername = sipAuthUsername
            self.sipAuthPassword = sipAuthPassword
            self.machineDetection = machineDetection
            self.machineDetectionTimeout = machineDetectionTimeout
            self.recordingStatusCallbackEvent = recordingStatusCallbackEvent
            self.trim = trim
            self.callerId = callerId
            self.callerDisplayName = callerDisplayName
            self.machineDetectionSpeechThreshold = machineDetectionSpeechThreshold
            self.machineDetectionSpeechEndThreshold = machineDetectionSpeechEndThreshold
            self.machineDetectionSilenceTimeout = machineDetectionSilenceTimeout
            self.asyncAmd = asyncAmd
            self.asyncAmdStatusCallback = asyncAmdStatusCallback
            self.asyncAmdStatusCallbackMethod = asyncAmdStatusCallbackMethod
            self.passports = passports
            self.byoc = byoc
            self.callReason = callReason
            self.callToken = callToken
            self.recordingTrack = recordingTrack
            self.timeLimit = timeLimit
            self.clientNotificationUrl = clientNotificationUrl
            self.url = url
            self.twiml = twiml
            self.applicationSid = applicationSid
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateUserDefinedMessage: Hashable, Sendable, Form.Coded {
        @Named("Content")
        public var content: String
        @Named("IdempotencyKey")
        public var idempotencyKey: String?

        public init(content: String, idempotencyKey: String? = nil) {
            self.content = content
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Url")
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Method")
        public var method: TwilioContracts1.Accounts.Calls.Request.Update.Method?
        @Named("Status")
        public var status: TwilioContracts1.Accounts.Calls.Request.Update.Status?
        @Named("FallbackUrl")
        public var fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("FallbackMethod")
        public var fallbackMethod: TwilioContracts1.Accounts.Calls.Request.Update.FallbackMethod?
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioContracts1.Accounts.Calls.Request.Update.StatusCallbackMethod?
        @Named("Twiml")
        public var twiml: String?
        @Named("TimeLimit")
        public var timeLimit: Int64?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            method: TwilioContracts1.Accounts.Calls.Request.Update.Method? = nil,
            status: TwilioContracts1.Accounts.Calls.Request.Update.Status? = nil,
            fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            fallbackMethod: TwilioContracts1.Accounts.Calls.Request.Update.FallbackMethod? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioContracts1.Accounts.Calls.Request.Update.StatusCallbackMethod? = nil,
            twiml: String? = nil,
            timeLimit: Int64? = nil
        ) {
            self.url = url
            self.method = method
            self.status = status
            self.fallbackUrl = fallbackUrl
            self.fallbackMethod = fallbackMethod
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.twiml = twiml
            self.timeLimit = timeLimit
        }
    }
}

extension TwilioContracts1.Accounts.Calls {
    public enum Reply {}
}

extension TwilioContracts1.Accounts.Calls.Reply {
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
        public var calls: [Twilio.Call]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            calls: [Twilio.Call]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.calls = calls
        }
    }
}

extension TwilioContracts1.Accounts.Calls.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case ringing
        case inProgress = "in-progress"
        case completed
        case busy
        case failed
        case noAnswer = "no-answer"
        case canceled
    }
}

extension TwilioContracts1.Accounts.Calls.Request.Create.Method {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Request.Create.FallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Request.Create.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Request.Create.RecordingStatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Request.Create.AsyncAmdStatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Request.Create {
    public enum Method: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Calls.Request.Create {
    public enum FallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Calls.Request.Create {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Calls.Request.Create {
    public enum RecordingStatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Calls.Request.Create {
    public enum AsyncAmdStatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Calls.Request.Update.Method {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Request.Update.FallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Request.Update.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Calls.Request.Update {
    public enum Method: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Calls.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case canceled
        case completed
    }
}

extension TwilioContracts1.Accounts.Calls.Request.Update {
    public enum FallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Calls.Request.Update {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
