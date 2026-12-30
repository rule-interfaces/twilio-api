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

extension TwilioContracts1.Accounts.Conferences {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Participants: Participants.Interface, Sendable {
        public protocol Interface {
            func get(accountSid: String, conferenceSid: String, callSid: String) async throws(Twilio.Failure) -> Twilio.ConferenceParticipant
            func update(
                accountSid: String,
                conferenceSid: String,
                callSid: String,
                _ request: TwilioContracts1.Accounts.Conferences.Participants.Request.Update
            ) async throws(Twilio.Failure) -> Twilio.ConferenceParticipant
            func delete(accountSid: String, conferenceSid: String, callSid: String) async throws(Twilio.Failure)
            func list(
                accountSid: String,
                conferenceSid: String,
                _ query: TwilioContracts1.Accounts.Conferences.Participants.Request.ListQuery
            ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.Conferences.Participants.Reply.List
            func create(
                accountSid: String,
                conferenceSid: String,
                _ request: TwilioContracts1.Accounts.Conferences.Participants.Request.Create
            ) async throws(Twilio.Failure) -> Twilio.ConferenceParticipant
        }
    }
}

extension TwilioContracts1.Accounts.Conferences.Participants: HTTP.Interface {}

extension TwilioContracts1.Accounts.Conferences.Participants.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Conferences"
        \.conferenceSid
        "Participants"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Conferences"
        \.conferenceSid
        "Participants"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts1.Accounts.Conferences.Participants.Request.Update.self)
    }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "Conferences"
        \.conferenceSid
        "Participants"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.Conferences.Participants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Conferences"
        \.conferenceSid
        "Participants.json"
        HTTP.Query.form(TwilioContracts1.Accounts.Conferences.Participants.Request.ListQuery.self)
    }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Conferences"
        \.conferenceSid
        "Participants.json"
        HTTP.Body.form(TwilioContracts1.Accounts.Conferences.Participants.Request.Create.self)
    }
}

extension TwilioContracts1.Accounts.Conferences.Participants {
    public enum Request {}
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Muted")
        public var muted: Bool?
        @Named("Hold")
        public var hold: Bool?
        @Named("HoldUrl")
        public var holdUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("HoldMethod")
        public var holdMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Update.HoldMethod?
        @Named("AnnounceUrl")
        public var announceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("AnnounceMethod")
        public var announceMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Update.AnnounceMethod?
        @Named("WaitUrl")
        public var waitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("WaitMethod")
        public var waitMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Update.WaitMethod?
        @Named("BeepOnExit")
        public var beepOnExit: Bool?
        @Named("EndConferenceOnExit")
        public var endConferenceOnExit: Bool?
        @Named("Coaching")
        public var coaching: Bool?
        @Named("CallSidToCoach")
        public var callSidToCoach: String?

        public init(
            muted: Bool? = nil,
            hold: Bool? = nil,
            holdUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            holdMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Update.HoldMethod? = nil,
            announceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            announceMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Update.AnnounceMethod? = nil,
            waitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            waitMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Update.WaitMethod? = nil,
            beepOnExit: Bool? = nil,
            endConferenceOnExit: Bool? = nil,
            coaching: Bool? = nil,
            callSidToCoach: String? = nil
        ) {
            self.muted = muted
            self.hold = hold
            self.holdUrl = holdUrl
            self.holdMethod = holdMethod
            self.announceUrl = announceUrl
            self.announceMethod = announceMethod
            self.waitUrl = waitUrl
            self.waitMethod = waitMethod
            self.beepOnExit = beepOnExit
            self.endConferenceOnExit = endConferenceOnExit
            self.coaching = coaching
            self.callSidToCoach = callSidToCoach
        }
    }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Muted")
        public var muted: Bool?
        @Named("Hold")
        public var hold: Bool?
        @Named("Coaching")
        public var coaching: Bool?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(muted: Bool? = nil, hold: Bool? = nil, coaching: Bool? = nil, pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.muted = muted
            self.hold = hold
            self.coaching = coaching
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("From")
        public var from: String
        @Named("To")
        public var to: String
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("StatusCallbackMethod")
        public var statusCallbackMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Create.StatusCallbackMethod?
        @Named("StatusCallbackEvent")
        public var statusCallbackEvent: [String]?
        @Named("Label")
        public var label: String?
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
        public var waitMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Create.WaitMethod?
        @Named("EarlyMedia")
        public var earlyMedia: Bool?
        @Named("MaxParticipants")
        public var maxParticipants: Int64?
        @Named("ConferenceRecord")
        public var conferenceRecord: String?
        @Named("ConferenceTrim")
        public var conferenceTrim: String?
        @Named("ConferenceStatusCallback")
        public var conferenceStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("ConferenceStatusCallbackMethod")
        public var conferenceStatusCallbackMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Create.ConferenceStatusCallbackMethod?
        @Named("ConferenceStatusCallbackEvent")
        public var conferenceStatusCallbackEvent: [String]?
        @Named("RecordingChannels")
        public var recordingChannels: String?
        @Named("RecordingStatusCallback")
        public var recordingStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("RecordingStatusCallbackMethod")
        public var recordingStatusCallbackMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Create.RecordingStatusCallbackMethod?
        @Named("SipAuthUsername")
        public var sipAuthUsername: String?
        @Named("SipAuthPassword")
        public var sipAuthPassword: String?
        @Named("Region")
        public var region: String?
        @Named("ConferenceRecordingStatusCallback")
        public var conferenceRecordingStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("ConferenceRecordingStatusCallbackMethod")
        public var conferenceRecordingStatusCallbackMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Create.ConferenceRecordingStatusCallbackMethod?
        @Named("RecordingStatusCallbackEvent")
        public var recordingStatusCallbackEvent: [String]?
        @Named("ConferenceRecordingStatusCallbackEvent")
        public var conferenceRecordingStatusCallbackEvent: [String]?
        @Named("Coaching")
        public var coaching: Bool?
        @Named("CallSidToCoach")
        public var callSidToCoach: String?
        @Named("JitterBufferSize")
        public var jitterBufferSize: String?
        @Named("Byoc")
        public var byoc: String?
        @Named("CallerId")
        public var callerId: String?
        @Named("CallReason")
        public var callReason: String?
        @Named("RecordingTrack")
        public var recordingTrack: String?
        @Named("RecordingConfigurationId")
        public var recordingConfigurationId: String?
        @Named("TimeLimit")
        public var timeLimit: Int64?
        @Named("MachineDetection")
        public var machineDetection: String?
        @Named("MachineDetectionTimeout")
        public var machineDetectionTimeout: Int64?
        @Named("MachineDetectionSpeechThreshold")
        public var machineDetectionSpeechThreshold: Int64?
        @Named("MachineDetectionSpeechEndThreshold")
        public var machineDetectionSpeechEndThreshold: Int64?
        @Named("MachineDetectionSilenceTimeout")
        public var machineDetectionSilenceTimeout: Int64?
        @Named("AmdStatusCallback")
        public var amdStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("AmdStatusCallbackMethod")
        public var amdStatusCallbackMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Create.AmdStatusCallbackMethod?
        @Named("Trim")
        public var trim: String?
        @Named("CallToken")
        public var callToken: String?
        @Named("Passports")
        public var passports: String?
        @Named("ClientNotificationUrl")
        public var clientNotificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("CallerDisplayName")
        public var callerDisplayName: String?
        @Named("EmergencyCallerPosition")
        public var emergencyCallerPosition: String?
        @Named("EmergencyCallerLocation")
        public var emergencyCallerLocation: String?
        @Named("EmergencyName")
        public var emergencyName: String?
        @Named("EmergencyAddress")
        public var emergencyAddress: String?
        @Named("EmergencyZipCode")
        public var emergencyZipCode: String?
        @Named("EmergencyCity")
        public var emergencyCity: String?
        @Named("EmergencyState")
        public var emergencyState: String?
        @Named("EmergencyCountry")
        public var emergencyCountry: String?

        @inline(never)
        public init(
            from: String,
            to: String,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Create.StatusCallbackMethod? = nil,
            statusCallbackEvent: [String]? = nil,
            label: String? = nil,
            timeout: Int64? = nil,
            record: Bool? = nil,
            muted: Bool? = nil,
            beep: String? = nil,
            startConferenceOnEnter: Bool? = nil,
            endConferenceOnExit: Bool? = nil,
            waitUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            waitMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Create.WaitMethod? = nil,
            earlyMedia: Bool? = nil,
            maxParticipants: Int64? = nil,
            conferenceRecord: String? = nil,
            conferenceTrim: String? = nil,
            conferenceStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            conferenceStatusCallbackMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Create.ConferenceStatusCallbackMethod? = nil,
            conferenceStatusCallbackEvent: [String]? = nil,
            recordingChannels: String? = nil,
            recordingStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            recordingStatusCallbackMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Create.RecordingStatusCallbackMethod? = nil,
            sipAuthUsername: String? = nil,
            sipAuthPassword: String? = nil,
            region: String? = nil,
            conferenceRecordingStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            conferenceRecordingStatusCallbackMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Create.ConferenceRecordingStatusCallbackMethod? = nil,
            recordingStatusCallbackEvent: [String]? = nil,
            conferenceRecordingStatusCallbackEvent: [String]? = nil,
            coaching: Bool? = nil,
            callSidToCoach: String? = nil,
            jitterBufferSize: String? = nil,
            byoc: String? = nil,
            callerId: String? = nil,
            callReason: String? = nil,
            recordingTrack: String? = nil,
            recordingConfigurationId: String? = nil,
            timeLimit: Int64? = nil,
            machineDetection: String? = nil,
            machineDetectionTimeout: Int64? = nil,
            machineDetectionSpeechThreshold: Int64? = nil,
            machineDetectionSpeechEndThreshold: Int64? = nil,
            machineDetectionSilenceTimeout: Int64? = nil,
            amdStatusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            amdStatusCallbackMethod: TwilioContracts1.Accounts.Conferences.Participants.Request.Create.AmdStatusCallbackMethod? = nil,
            trim: String? = nil,
            callToken: String? = nil,
            passports: String? = nil,
            clientNotificationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            callerDisplayName: String? = nil,
            emergencyCallerPosition: String? = nil,
            emergencyCallerLocation: String? = nil,
            emergencyName: String? = nil,
            emergencyAddress: String? = nil,
            emergencyZipCode: String? = nil,
            emergencyCity: String? = nil,
            emergencyState: String? = nil,
            emergencyCountry: String? = nil
        ) {
            self.from = from
            self.to = to
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.statusCallbackEvent = statusCallbackEvent
            self.label = label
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
            self.conferenceRecord = conferenceRecord
            self.conferenceTrim = conferenceTrim
            self.conferenceStatusCallback = conferenceStatusCallback
            self.conferenceStatusCallbackMethod = conferenceStatusCallbackMethod
            self.conferenceStatusCallbackEvent = conferenceStatusCallbackEvent
            self.recordingChannels = recordingChannels
            self.recordingStatusCallback = recordingStatusCallback
            self.recordingStatusCallbackMethod = recordingStatusCallbackMethod
            self.sipAuthUsername = sipAuthUsername
            self.sipAuthPassword = sipAuthPassword
            self.region = region
            self.conferenceRecordingStatusCallback = conferenceRecordingStatusCallback
            self.conferenceRecordingStatusCallbackMethod = conferenceRecordingStatusCallbackMethod
            self.recordingStatusCallbackEvent = recordingStatusCallbackEvent
            self.conferenceRecordingStatusCallbackEvent = conferenceRecordingStatusCallbackEvent
            self.coaching = coaching
            self.callSidToCoach = callSidToCoach
            self.jitterBufferSize = jitterBufferSize
            self.byoc = byoc
            self.callerId = callerId
            self.callReason = callReason
            self.recordingTrack = recordingTrack
            self.recordingConfigurationId = recordingConfigurationId
            self.timeLimit = timeLimit
            self.machineDetection = machineDetection
            self.machineDetectionTimeout = machineDetectionTimeout
            self.machineDetectionSpeechThreshold = machineDetectionSpeechThreshold
            self.machineDetectionSpeechEndThreshold = machineDetectionSpeechEndThreshold
            self.machineDetectionSilenceTimeout = machineDetectionSilenceTimeout
            self.amdStatusCallback = amdStatusCallback
            self.amdStatusCallbackMethod = amdStatusCallbackMethod
            self.trim = trim
            self.callToken = callToken
            self.passports = passports
            self.clientNotificationUrl = clientNotificationUrl
            self.callerDisplayName = callerDisplayName
            self.emergencyCallerPosition = emergencyCallerPosition
            self.emergencyCallerLocation = emergencyCallerLocation
            self.emergencyName = emergencyName
            self.emergencyAddress = emergencyAddress
            self.emergencyZipCode = emergencyZipCode
            self.emergencyCity = emergencyCity
            self.emergencyState = emergencyState
            self.emergencyCountry = emergencyCountry
        }
    }
}

extension TwilioContracts1.Accounts.Conferences.Participants {
    public enum Reply {}
}

extension TwilioContracts1.Accounts.Conferences.Participants.Reply {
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
        public var participants: [Twilio.ConferenceParticipant]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            participants: [Twilio.ConferenceParticipant]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.participants = participants
        }
    }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request.Update.HoldMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request.Update.AnnounceMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request.Update.WaitMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request.Update {
    public enum HoldMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request.Update {
    public enum AnnounceMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request.Update {
    public enum WaitMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request.Create.StatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request.Create.WaitMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request.Create.ConferenceStatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request.Create.RecordingStatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request.Create.ConferenceRecordingStatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request.Create.AmdStatusCallbackMethod {
    public var description: String { rawValue }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request.Create {
    public enum StatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request.Create {
    public enum WaitMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request.Create {
    public enum ConferenceStatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request.Create {
    public enum RecordingStatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request.Create {
    public enum ConferenceRecordingStatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioContracts1.Accounts.Conferences.Participants.Request.Create {
    public enum AmdStatusCallbackMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}
