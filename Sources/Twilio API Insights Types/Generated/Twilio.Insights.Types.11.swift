public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1VideoRoomSummary: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var roomSid: String?
        public var roomName: String?
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var roomType: Twilio.Insights.V1VideoRoomSummary.RoomType?
        public var roomStatus: Twilio.Insights.V1VideoRoomSummary.RoomStatus?
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var statusCallbackMethod: Twilio.Insights.V1VideoRoomSummary.StatusCallbackMethod?
        public var createdMethod: Twilio.Insights.V1VideoRoomSummary.CreatedMethod?
        public var endReason: Twilio.Insights.V1VideoRoomSummary.EndReason?
        public var maxParticipants: Int64?
        public var uniqueParticipants: Int64?
        public var uniqueParticipantIdentities: Int64?
        public var concurrentParticipants: Int64?
        public var maxConcurrentParticipants: Int64?
        public var codecs: [Twilio.Insights.V1VideoRoomSummary.Codecs]?
        public var mediaRegion: Twilio.Insights.V1VideoRoomSummary.MediaRegion?
        public var durationSec: Int64?
        public var totalParticipantDurationSec: Int64?
        public var totalRecordingDurationSec: Int64?
        public var processingState: Twilio.Insights.V1VideoRoomSummary.ProcessingState?
        public var recordingEnabled: Bool?
        public var edgeLocation: Twilio.Insights.V1VideoRoomSummary.EdgeLocation?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            accountSid: String? = nil,
            roomSid: String? = nil,
            roomName: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            roomType: Twilio.Insights.V1VideoRoomSummary.RoomType? = nil,
            roomStatus: Twilio.Insights.V1VideoRoomSummary.RoomStatus? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: Twilio.Insights.V1VideoRoomSummary.StatusCallbackMethod? = nil,
            createdMethod: Twilio.Insights.V1VideoRoomSummary.CreatedMethod? = nil,
            endReason: Twilio.Insights.V1VideoRoomSummary.EndReason? = nil,
            maxParticipants: Int64? = nil,
            uniqueParticipants: Int64? = nil,
            uniqueParticipantIdentities: Int64? = nil,
            concurrentParticipants: Int64? = nil,
            maxConcurrentParticipants: Int64? = nil,
            codecs: [Twilio.Insights.V1VideoRoomSummary.Codecs]? = nil,
            mediaRegion: Twilio.Insights.V1VideoRoomSummary.MediaRegion? = nil,
            durationSec: Int64? = nil,
            totalParticipantDurationSec: Int64? = nil,
            totalRecordingDurationSec: Int64? = nil,
            processingState: Twilio.Insights.V1VideoRoomSummary.ProcessingState? = nil,
            recordingEnabled: Bool? = nil,
            edgeLocation: Twilio.Insights.V1VideoRoomSummary.EdgeLocation? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.accountSid = accountSid
            self.roomSid = roomSid
            self.roomName = roomName
            self.createTime = createTime
            self.endTime = endTime
            self.roomType = roomType
            self.roomStatus = roomStatus
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.createdMethod = createdMethod
            self.endReason = endReason
            self.maxParticipants = maxParticipants
            self.uniqueParticipants = uniqueParticipants
            self.uniqueParticipantIdentities = uniqueParticipantIdentities
            self.concurrentParticipants = concurrentParticipants
            self.maxConcurrentParticipants = maxConcurrentParticipants
            self.codecs = codecs
            self.mediaRegion = mediaRegion
            self.durationSec = durationSec
            self.totalParticipantDurationSec = totalParticipantDurationSec
            self.totalRecordingDurationSec = totalRecordingDurationSec
            self.processingState = processingState
            self.recordingEnabled = recordingEnabled
            self.edgeLocation = edgeLocation
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Insights.V1VideoRoomSummary.RoomType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "go": .go
            case "peer_to_peer": .peerToPeer
            case "group": .group
            case "group_small": .groupSmall
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .go: "go"
        case .peerToPeer: "peer_to_peer"
        case .group: "group"
        case .groupSmall: "group_small"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1VideoRoomSummary.RoomStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1VideoRoomSummary.StatusCallbackMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1VideoRoomSummary.CreatedMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sdk": .sdk
            case "ad_hoc": .adHoc
            case "api": .api
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sdk: "sdk"
        case .adHoc: "ad_hoc"
        case .api: "api"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1VideoRoomSummary.EndReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "room_ended_via_api": .roomEndedViaApi
            case "timeout": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .roomEndedViaApi: "room_ended_via_api"
        case .timeout: "timeout"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1VideoRoomSummary.Codecs {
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

extension Twilio.Insights.V1VideoRoomSummary.MediaRegion {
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

extension Twilio.Insights.V1VideoRoomSummary.ProcessingState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "complete": .complete
            case "in_progress": .inProgress
            case "timeout": .timeout
            case "not_started": .notStarted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .complete: "complete"
        case .inProgress: "in_progress"
        case .timeout: "timeout"
        case .notStarted: "not_started"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1VideoRoomSummary.EdgeLocation {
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

extension Twilio.Insights.V1VideoRoomSummary {
    public enum RoomType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case go
        case peerToPeer
        case group
        case groupSmall
        case other(String)
    }
}

extension Twilio.Insights.V1VideoRoomSummary {
    public enum RoomStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}

extension Twilio.Insights.V1VideoRoomSummary {
    public enum StatusCallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Insights.V1VideoRoomSummary {
    public enum CreatedMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sdk
        case adHoc
        case api
        case other(String)
    }
}

extension Twilio.Insights.V1VideoRoomSummary {
    public enum EndReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case roomEndedViaApi
        case timeout
        case other(String)
    }
}

extension Twilio.Insights.V1VideoRoomSummary {
    public enum Codecs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vp8
        case h264
        case vp9
        case opus
        case other(String)
    }
}

extension Twilio.Insights.V1VideoRoomSummary {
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

extension Twilio.Insights.V1VideoRoomSummary {
    public enum ProcessingState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case complete
        case inProgress
        case timeout
        case notStarted
        case other(String)
    }
}

extension Twilio.Insights.V1VideoRoomSummary {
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
