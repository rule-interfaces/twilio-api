public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Video {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoomParticipantAnonymize: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var roomSid: String?
        public var accountSid: String?
        public var status: Twilio.Video.RoomParticipantAnonymize.Status?
        public var identity: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var duration: Int64?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            roomSid: String? = nil,
            accountSid: String? = nil,
            status: Twilio.Video.RoomParticipantAnonymize.Status? = nil,
            identity: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            duration: Int64? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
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
        }
    }
}

extension Twilio.Video.RoomParticipantAnonymize.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connected": .connected
            case "disconnected": .disconnected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connected: "connected"
        case .disconnected: "disconnected"
        case .other(let value): value
        }
    }
}

extension Twilio.Video.RoomParticipantAnonymize {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connected
        case disconnected
        case other(String)
    }
}
