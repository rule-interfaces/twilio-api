public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Video {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoomParticipantSubscribedTrack: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var participantSid: String?
        public var publisherSid: String?
        public var roomSid: String?
        public var name: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enabled: Bool?
        public var kind: Twilio.Video.RoomParticipantSubscribedTrack.Kind?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            participantSid: String? = nil,
            publisherSid: String? = nil,
            roomSid: String? = nil,
            name: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enabled: Bool? = nil,
            kind: Twilio.Video.RoomParticipantSubscribedTrack.Kind? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.participantSid = participantSid
            self.publisherSid = publisherSid
            self.roomSid = roomSid
            self.name = name
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.enabled = enabled
            self.kind = kind
            self.url = url
        }
    }
}

extension Twilio.Video.RoomParticipantSubscribedTrack.Kind {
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

extension Twilio.Video.RoomParticipantSubscribedTrack {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audio
        case video
        case data
        case other(String)
    }
}
