public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Video {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionHook: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var friendlyName: String?
        public var enabled: Bool?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sid: String?
        public var audioSources: [String]?
        public var audioSourcesExcluded: [String]?
        public var videoLayout: JSON?
        public var resolution: String?
        public var trim: Bool?
        public var format: Twilio.Video.CompositionHook.Format?
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var statusCallbackMethod: Twilio.Video.CompositionHook.StatusCallbackMethod?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            friendlyName: String? = nil,
            enabled: Bool? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sid: String? = nil,
            audioSources: [String]? = nil,
            audioSourcesExcluded: [String]? = nil,
            videoLayout: JSON? = nil,
            resolution: String? = nil,
            trim: Bool? = nil,
            format: Twilio.Video.CompositionHook.Format? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            statusCallbackMethod: Twilio.Video.CompositionHook.StatusCallbackMethod? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.enabled = enabled
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.sid = sid
            self.audioSources = audioSources
            self.audioSourcesExcluded = audioSourcesExcluded
            self.videoLayout = videoLayout
            self.resolution = resolution
            self.trim = trim
            self.format = format
            self.statusCallback = statusCallback
            self.statusCallbackMethod = statusCallbackMethod
            self.url = url
        }
    }
}

extension Twilio.Video.CompositionHook.Format {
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

extension Twilio.Video.CompositionHook.StatusCallbackMethod {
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

extension Twilio.Video.CompositionHook {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mp4
        case webm
        case other(String)
    }
}

extension Twilio.Video.CompositionHook {
    public enum StatusCallbackMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
