public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Video {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Composition: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var status: Twilio.Video.Composition.Status?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateCompleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateDeleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sid: String?
        public var roomSid: String?
        public var audioSources: [String]?
        public var audioSourcesExcluded: [String]?
        public var videoLayout: JSON?
        public var resolution: String?
        public var trim: Bool?
        public var format: Twilio.Video.Composition.Format?
        public var bitrate: Int64?
        public var size: Int64?
        public var duration: Int64?
        public var mediaExternalLocation: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var statusCallbackMethod: Twilio.Video.Composition.StatusCallbackMethod?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            accountSid: String? = nil,
            status: Twilio.Video.Composition.Status? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCompleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateDeleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sid: String? = nil,
            roomSid: String? = nil,
            audioSources: [String]? = nil,
            audioSourcesExcluded: [String]? = nil,
            videoLayout: JSON? = nil,
            resolution: String? = nil,
            trim: Bool? = nil,
            format: Twilio.Video.Composition.Format? = nil,
            bitrate: Int64? = nil,
            size: Int64? = nil,
            duration: Int64? = nil,
            mediaExternalLocation: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: Twilio.Video.Composition.StatusCallbackMethod? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.accountSid = accountSid
            self.status = status
            self.dateCreated = dateCreated
            self.dateCompleted = dateCompleted
            self.dateDeleted = dateDeleted
            self.sid = sid
            self.roomSid = roomSid
            self.audioSources = audioSources
            self.audioSourcesExcluded = audioSourcesExcluded
            self.videoLayout = videoLayout
            self.resolution = resolution
            self.trim = trim
            self.format = format
            self.bitrate = bitrate
            self.size = size
            self.duration = duration
            self.mediaExternalLocation = mediaExternalLocation
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Video.Composition.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enqueued": .enqueued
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
        case .enqueued: "enqueued"
        case .processing: "processing"
        case .completed: "completed"
        case .deleted: "deleted"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Twilio.Video.Composition.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mp4": .mp4
            case "webm": .webm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mp4: "mp4"
        case .webm: "webm"
        case .other(let value): value
        }
    }
}

extension Twilio.Video.Composition.StatusCallbackMethod {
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

extension Twilio.Video.Composition {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enqueued
        case processing
        case completed
        case deleted
        case failed
        case other(String)
    }
}

extension Twilio.Video.Composition {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mp4
        case webm
        case other(String)
    }
}

extension Twilio.Video.Composition {
    public enum StatusCallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
