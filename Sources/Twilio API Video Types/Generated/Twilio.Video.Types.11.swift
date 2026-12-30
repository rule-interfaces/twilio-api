public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Video {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoomRecording: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var status: Twilio.Video.RoomRecording.Status?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sid: String?
        public var sourceSid: String?
        public var size: Int64?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var type: Twilio.Video.RoomRecording.TypeValue?
        public var duration: Int64?
        public var containerFormat: Twilio.Video.RoomRecording.ContainerFormat?
        public var codec: Twilio.Video.RoomRecording.CodecValue?
        public var groupingSids: JSON?
        public var trackName: String?
        public var offset: Int64?
        public var mediaExternalLocation: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var roomSid: String?
        public var links: JSON?

        public init(
            accountSid: String? = nil,
            status: Twilio.Video.RoomRecording.Status? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sid: String? = nil,
            sourceSid: String? = nil,
            size: Int64? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            type: Twilio.Video.RoomRecording.TypeValue? = nil,
            duration: Int64? = nil,
            containerFormat: Twilio.Video.RoomRecording.ContainerFormat? = nil,
            codec: Twilio.Video.RoomRecording.CodecValue? = nil,
            groupingSids: JSON? = nil,
            trackName: String? = nil,
            offset: Int64? = nil,
            mediaExternalLocation: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            roomSid: String? = nil,
            links: JSON? = nil
        ) {
            self.accountSid = accountSid
            self.status = status
            self.dateCreated = dateCreated
            self.sid = sid
            self.sourceSid = sourceSid
            self.size = size
            self.url = url
            self.type = type
            self.duration = duration
            self.containerFormat = containerFormat
            self.codec = codec
            self.groupingSids = groupingSids
            self.trackName = trackName
            self.offset = offset
            self.mediaExternalLocation = mediaExternalLocation
            self.roomSid = roomSid
            self.links = links
        }
    }
}

extension Twilio.Video.RoomRecording.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "processing": .processing
            case "completed": .completed
            case "deleted": .deleted
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processing: "processing"
        case .completed: "completed"
        case .deleted: "deleted"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Twilio.Video.RoomRecording.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "audio": .audio
            case "video": .video
            case "data": .data
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audio: "audio"
        case .video: "video"
        case .data: "data"
        case .other(let value): value
        }
    }
}

extension Twilio.Video.RoomRecording.ContainerFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mka": .mka
            case "mkv": .mkv
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mka: "mka"
        case .mkv: "mkv"
        case .other(let value): value
        }
    }
}

extension Twilio.Video.RoomRecording.CodecValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VP8": .vp8
            case "H264": .h264
            case "OPUS": .opus
            case "PCMU": .pcmu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .vp8: "VP8"
        case .h264: "H264"
        case .opus: "OPUS"
        case .pcmu: "PCMU"
        case .other(let value): value
        }
    }
}

extension Twilio.Video.RoomRecording {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processing
        case completed
        case deleted
        case failed
        case other(String)
    }
}

extension Twilio.Video.RoomRecording {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audio
        case video
        case data
        case other(String)
    }
}

extension Twilio.Video.RoomRecording {
    public enum ContainerFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mka
        case mkv
        case other(String)
    }
}

extension Twilio.Video.RoomRecording {
    public enum CodecValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vp8
        case h264
        case opus
        case pcmu
        case other(String)
    }
}
