public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Video {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoomParticipant: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var roomSid: String?
        public var accountSid: String?
        public var status: Twilio.Video.RoomParticipant.Status?
        public var identity: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var duration: Int64?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            roomSid: String? = nil,
            accountSid: String? = nil,
            status: Twilio.Video.RoomParticipant.Status? = nil,
            identity: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            duration: Int64? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.roomSid = roomSid
            self.accountSid = accountSid
            self.status = status
            self.identity = identity
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.startTime = startTime
            self.endTime = endTime
            self.duration = duration
            self.url = url
            self.links = links
        }
    }
}

extension Twilio.Video.RoomParticipant.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connected": .connected
            case "disconnected": .disconnected
            case "reconnecting": .reconnecting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connected: "connected"
        case .disconnected: "disconnected"
        case .reconnecting: "reconnecting"
        case .other(let value): value
        }
    }
}

extension Twilio.Video.RoomParticipant {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connected
        case disconnected
        case reconnecting
        case other(String)
    }
}
