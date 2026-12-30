public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Video {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoomParticipantSubscribeRule: Hashable, Sendable, JSON.Coded {
        public var participantSid: String?
        public var roomSid: String?
        public var rules: [Twilio.Video.RoomParticipantSubscribeRule.Rules]?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            participantSid: String? = nil,
            roomSid: String? = nil,
            rules: [Twilio.Video.RoomParticipantSubscribeRule.Rules]? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.participantSid = participantSid
            self.roomSid = roomSid
            self.rules = rules
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
        }
    }
}

extension Twilio.Video.RoomParticipantSubscribeRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rules: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var all: Bool?
        public var publisher: String?
        public var track: String?
        public var kind: String?
        public var priority: String?

        public init(type: String? = nil, all: Bool? = nil, publisher: String? = nil, track: String? = nil, kind: String? = nil, priority: String? = nil) {
            self.type = type
            self.all = all
            self.publisher = publisher
            self.track = track
            self.kind = kind
            self.priority = priority
        }
    }
}
