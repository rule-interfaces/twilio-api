public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Video {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Room: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var status: Twilio.Video.Room.Status?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var accountSid: String?
        public var enableTurn: Bool?
        public var uniqueName: String?
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var statusCallbackMethod: Twilio.Video.Room.StatusCallbackMethod?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var duration: Int64?
        public var type: Twilio.Video.Room.TypeValue?
        public var maxParticipants: Int64?
        public var maxParticipantDuration: Int64?
        public var maxConcurrentPublishedTracks: Int64?
        public var recordParticipantsOnConnect: Bool?
        public var videoCodecs: [Twilio.Video.Room.VideoCodecs]?
        public var mediaRegion: String?
        public var audioOnly: Bool?
        public var emptyRoomTimeout: Int64?
        public var unusedRoomTimeout: Int64?
        public var largeRoom: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            status: Twilio.Video.Room.Status? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            accountSid: String? = nil,
            enableTurn: Bool? = nil,
            uniqueName: String? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: Twilio.Video.Room.StatusCallbackMethod? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            duration: Int64? = nil,
            type: Twilio.Video.Room.TypeValue? = nil,
            maxParticipants: Int64? = nil,
            maxParticipantDuration: Int64? = nil,
            maxConcurrentPublishedTracks: Int64? = nil,
            recordParticipantsOnConnect: Bool? = nil,
            videoCodecs: [Twilio.Video.Room.VideoCodecs]? = nil,
            mediaRegion: String? = nil,
            audioOnly: Bool? = nil,
            emptyRoomTimeout: Int64? = nil,
            unusedRoomTimeout: Int64? = nil,
            largeRoom: Bool? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.status = status
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.accountSid = accountSid
            self.enableTurn = enableTurn
            self.uniqueName = uniqueName
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.endTime = endTime
            self.duration = duration
            self.type = type
            self.maxParticipants = maxParticipants
            self.maxParticipantDuration = maxParticipantDuration
            self.maxConcurrentPublishedTracks = maxConcurrentPublishedTracks
            self.recordParticipantsOnConnect = recordParticipantsOnConnect
            self.videoCodecs = videoCodecs
            self.mediaRegion = mediaRegion
            self.audioOnly = audioOnly
            self.emptyRoomTimeout = emptyRoomTimeout
            self.unusedRoomTimeout = unusedRoomTimeout
            self.largeRoom = largeRoom
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Video.Room.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in-progress": .inProgress
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in-progress"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Twilio.Video.Room.StatusCallbackMethod {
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

extension Twilio.Video.Room.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "group": .group
            case "go": .go
            case "peer-to-peer": .peerToPeer
            case "group-small": .groupSmall
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .group: "group"
        case .go: "go"
        case .peerToPeer: "peer-to-peer"
        case .groupSmall: "group-small"
        case .other(let value): value
        }
    }
}

extension Twilio.Video.Room.VideoCodecs {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VP8": .vp8
            case "H264": .h264
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .vp8: "VP8"
        case .h264: "H264"
        case .other(let value): value
        }
    }
}

extension Twilio.Video.Room {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case failed
        case other(String)
    }
}

extension Twilio.Video.Room {
    public enum StatusCallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}

extension Twilio.Video.Room {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case group
        case go
        case peerToPeer
        case groupSmall
        case other(String)
    }
}

extension Twilio.Video.Room {
    public enum VideoCodecs: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vp8
        case h264
        case other(String)
    }
}
