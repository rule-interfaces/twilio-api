public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1VideoRoomSummaryVideoParticipantSummary: Hashable, Sendable, JSON.Coded {
        public var participantSid: String?
        public var participantIdentity: String?
        public var joinTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var leaveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var durationSec: Int64?
        public var accountSid: String?
        public var roomSid: String?
        public var status: Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary.Status?
        public var codecs: [Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary.Codecs]?
        public var endReason: String?
        public var errorCode: Int64?
        public var errorCodeUrl: String?
        public var mediaRegion: Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary.MediaRegion?
        public var properties: JSON?
        public var edgeLocation: Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary.EdgeLocation?
        public var publisherInfo: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            participantSid: String? = nil,
            participantIdentity: String? = nil,
            joinTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            leaveTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            durationSec: Int64? = nil,
            accountSid: String? = nil,
            roomSid: String? = nil,
            status: Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary.Status? = nil,
            codecs: [Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary.Codecs]? = nil,
            endReason: String? = nil,
            errorCode: Int64? = nil,
            errorCodeUrl: String? = nil,
            mediaRegion: Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary.MediaRegion? = nil,
            properties: JSON? = nil,
            edgeLocation: Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary.EdgeLocation? = nil,
            publisherInfo: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.participantSid = participantSid
            self.participantIdentity = participantIdentity
            self.joinTime = joinTime
            self.leaveTime = leaveTime
            self.durationSec = durationSec
            self.accountSid = accountSid
            self.roomSid = roomSid
            self.status = status
            self.codecs = codecs
            self.endReason = endReason
            self.errorCode = errorCode
            self.errorCodeUrl = errorCodeUrl
            self.mediaRegion = mediaRegion
            self.properties = properties
            self.edgeLocation = edgeLocation
            self.publisherInfo = publisherInfo
            self.url = url
        }
    }
}

extension Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "connected": .connected
            case "completed": .completed
            case "disconnected": .disconnected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .connected: "connected"
        case .completed: "completed"
        case .disconnected: "disconnected"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary.Codecs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VP8": .vp8
            case "H264": .h264
            case "VP9": .vp9
            case "opus": .opus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .vp8: "VP8"
        case .h264: "H264"
        case .vp9: "VP9"
        case .opus: "opus"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary.MediaRegion {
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
            case "in1": .in1
            case "de1": .de1
            case "gll": .gll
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
        case .in1: "in1"
        case .de1: "de1"
        case .gll: "gll"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary.EdgeLocation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ashburn": .ashburn
            case "dublin": .dublin
            case "frankfurt": .frankfurt
            case "singapore": .singapore
            case "sydney": .sydney
            case "sao_paulo": .saoPaulo
            case "roaming": .roaming
            case "umatilla": .umatilla
            case "tokyo": .tokyo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ashburn: "ashburn"
        case .dublin: "dublin"
        case .frankfurt: "frankfurt"
        case .singapore: "singapore"
        case .sydney: "sydney"
        case .saoPaulo: "sao_paulo"
        case .roaming: "roaming"
        case .umatilla: "umatilla"
        case .tokyo: "tokyo"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case connected
        case completed
        case disconnected
        case other(String)
    }
}

extension Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary {
    public enum Codecs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vp8
        case h264
        case vp9
        case opus
        case other(String)
    }
}

extension Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary {
    public enum MediaRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case us1
        case us2
        case au1
        case br1
        case ie1
        case jp1
        case sg1
        case in1
        case de1
        case gll
        case other(String)
    }
}

extension Twilio.Insights.V1VideoRoomSummaryVideoParticipantSummary {
    public enum EdgeLocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ashburn
        case dublin
        case frankfurt
        case singapore
        case sydney
        case saoPaulo
        case roaming
        case umatilla
        case tokyo
        case other(String)
    }
}
