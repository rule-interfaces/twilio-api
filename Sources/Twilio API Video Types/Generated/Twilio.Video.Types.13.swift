public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Video {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoomTranscriptions: Hashable, Sendable, JSON.Coded {
        public var ttid: String?
        public var accountSid: String?
        public var roomSid: String?
        public var sourceSid: String?
        public var status: Twilio.Video.RoomTranscriptions.Status?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var duration: Int64?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var configuration: JSON?

        public init(
            ttid: String? = nil,
            accountSid: String? = nil,
            roomSid: String? = nil,
            sourceSid: String? = nil,
            status: Twilio.Video.RoomTranscriptions.Status? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            duration: Int64? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            configuration: JSON? = nil
        ) {
            self.ttid = ttid
            self.accountSid = accountSid
            self.roomSid = roomSid
            self.sourceSid = sourceSid
            self.status = status
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.startTime = startTime
            self.endTime = endTime
            self.duration = duration
            self.url = url
            self.configuration = configuration
        }
    }
}

extension Twilio.Video.RoomTranscriptions.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "started": .started
            case "stopped": .stopped
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .started: "started"
        case .stopped: "stopped"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Twilio.Video.RoomTranscriptions {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case stopped
        case failed
        case other(String)
    }
}
