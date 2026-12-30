public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ConferenceParticipant: Hashable, Sendable, JSON.Coded {
        public var participantSid: String?
        public var label: String?
        public var conferenceSid: String?
        public var callSid: String?
        public var accountSid: String?
        public var callDirection: Twilio.Insights.V1ConferenceParticipant.CallDirection?
        public var from: String?
        public var to: String?
        public var callStatus: Twilio.Insights.V1ConferenceParticipant.CallStatus?
        public var countryCode: String?
        public var isModerator: Bool?
        public var joinTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var leaveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var durationSeconds: Int64?
        public var outboundQueueLength: Int64?
        public var outboundTimeInQueue: Int64?
        public var jitterBufferSize: Twilio.Insights.V1ConferenceParticipant.JitterBufferSize?
        public var isCoach: Bool?
        public var coachedParticipants: [String]?
        public var participantRegion: Twilio.Insights.V1ConferenceParticipant.ParticipantRegion?
        public var conferenceRegion: Twilio.Insights.V1ConferenceParticipant.ConferenceRegion?
        public var callType: Twilio.Insights.V1ConferenceParticipant.CallType?
        public var processingState: Twilio.Insights.V1ConferenceParticipant.ProcessingState?
        public var properties: JSON?
        public var events: JSON?
        public var metrics: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            participantSid: String? = nil,
            label: String? = nil,
            conferenceSid: String? = nil,
            callSid: String? = nil,
            accountSid: String? = nil,
            callDirection: Twilio.Insights.V1ConferenceParticipant.CallDirection? = nil,
            from: String? = nil,
            to: String? = nil,
            callStatus: Twilio.Insights.V1ConferenceParticipant.CallStatus? = nil,
            countryCode: String? = nil,
            isModerator: Bool? = nil,
            joinTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            leaveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            durationSeconds: Int64? = nil,
            outboundQueueLength: Int64? = nil,
            outboundTimeInQueue: Int64? = nil,
            jitterBufferSize: Twilio.Insights.V1ConferenceParticipant.JitterBufferSize? = nil,
            isCoach: Bool? = nil,
            coachedParticipants: [String]? = nil,
            participantRegion: Twilio.Insights.V1ConferenceParticipant.ParticipantRegion? = nil,
            conferenceRegion: Twilio.Insights.V1ConferenceParticipant.ConferenceRegion? = nil,
            callType: Twilio.Insights.V1ConferenceParticipant.CallType? = nil,
            processingState: Twilio.Insights.V1ConferenceParticipant.ProcessingState? = nil,
            properties: JSON? = nil,
            events: JSON? = nil,
            metrics: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.participantSid = participantSid
            self.label = label
            self.conferenceSid = conferenceSid
            self.callSid = callSid
            self.accountSid = accountSid
            self.callDirection = callDirection
            self.from = from
            self.to = to
            self.callStatus = callStatus
            self.countryCode = countryCode
            self.isModerator = isModerator
            self.joinTime = joinTime
            self.leaveTime = leaveTime
            self.durationSeconds = durationSeconds
            self.outboundQueueLength = outboundQueueLength
            self.outboundTimeInQueue = outboundTimeInQueue
            self.jitterBufferSize = jitterBufferSize
            self.isCoach = isCoach
            self.coachedParticipants = coachedParticipants
            self.participantRegion = participantRegion
            self.conferenceRegion = conferenceRegion
            self.callType = callType
            self.processingState = processingState
            self.properties = properties
            self.events = events
            self.metrics = metrics
            self.url = url
        }
    }
}

extension Twilio.Insights.V1ConferenceParticipant.CallDirection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inbound": .inbound
            case "outbound": .outbound
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inbound: "inbound"
        case .outbound: "outbound"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1ConferenceParticipant.CallStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "answered": .answered
            case "completed": .completed
            case "busy": .busy
            case "fail": .fail
            case "noanswer": .noanswer
            case "ringing": .ringing
            case "canceled": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .answered: "answered"
        case .completed: "completed"
        case .busy: "busy"
        case .fail: "fail"
        case .noanswer: "noanswer"
        case .ringing: "ringing"
        case .canceled: "canceled"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1ConferenceParticipant.JitterBufferSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "large": .large
            case "small": .small
            case "medium": .medium
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .large: "large"
        case .small: "small"
        case .medium: "medium"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1ConferenceParticipant.ParticipantRegion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us1": .us1
            case "us2": .us2
            case "au1": .au1
            case "br1": .br1
            case "ie1": .ie1
            case "jp1": .jp1
            case "sg1": .sg1
            case "de1": .de1
            case "in1": .in1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .us1: "us1"
        case .us2: "us2"
        case .au1: "au1"
        case .br1: "br1"
        case .ie1: "ie1"
        case .jp1: "jp1"
        case .sg1: "sg1"
        case .de1: "de1"
        case .in1: "in1"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1ConferenceParticipant.ConferenceRegion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us1": .us1
            case "us2": .us2
            case "au1": .au1
            case "br1": .br1
            case "ie1": .ie1
            case "jp1": .jp1
            case "sg1": .sg1
            case "de1": .de1
            case "in1": .in1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .us1: "us1"
        case .us2: "us2"
        case .au1: "au1"
        case .br1: "br1"
        case .ie1: "ie1"
        case .jp1: "jp1"
        case .sg1: "sg1"
        case .de1: "de1"
        case .in1: "in1"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1ConferenceParticipant.CallType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "carrier": .carrier
            case "client": .client
            case "sip": .sip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .carrier: "carrier"
        case .client: "client"
        case .sip: "sip"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1ConferenceParticipant.ProcessingState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complete": .complete
            case "in_progress": .inProgress
            case "timeout": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "complete"
        case .inProgress: "in_progress"
        case .timeout: "timeout"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1ConferenceParticipant {
    public enum CallDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inbound
        case outbound
        case other(String)
    }
}

extension Twilio.Insights.V1ConferenceParticipant {
    public enum CallStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case answered
        case completed
        case busy
        case fail
        case noanswer
        case ringing
        case canceled
        case other(String)
    }
}

extension Twilio.Insights.V1ConferenceParticipant {
    public enum JitterBufferSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case large
        case small
        case medium
        case off
        case other(String)
    }
}

extension Twilio.Insights.V1ConferenceParticipant {
    public enum ParticipantRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case us1
        case us2
        case au1
        case br1
        case ie1
        case jp1
        case sg1
        case de1
        case in1
        case other(String)
    }
}

extension Twilio.Insights.V1ConferenceParticipant {
    public enum ConferenceRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case us1
        case us2
        case au1
        case br1
        case ie1
        case jp1
        case sg1
        case de1
        case in1
        case other(String)
    }
}

extension Twilio.Insights.V1ConferenceParticipant {
    public enum CallType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case carrier
        case client
        case sip
        case other(String)
    }
}

extension Twilio.Insights.V1ConferenceParticipant {
    public enum ProcessingState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case inProgress
        case timeout
        case other(String)
    }
}
