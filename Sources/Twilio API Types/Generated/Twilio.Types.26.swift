public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConferenceParticipant: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var callSid: String?
        public var label: String?
        public var callSidToCoach: String?
        public var coaching: Bool?
        public var conferenceSid: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var endConferenceOnExit: Bool?
        public var muted: Bool?
        public var hold: Bool?
        public var startConferenceOnEnter: Bool?
        public var status: Twilio.ConferenceParticipant.Status?
        public var queueTime: String?
        public var uri: String?

        public init(
            accountSid: String? = nil,
            callSid: String? = nil,
            label: String? = nil,
            callSidToCoach: String? = nil,
            coaching: Bool? = nil,
            conferenceSid: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            endConferenceOnExit: Bool? = nil,
            muted: Bool? = nil,
            hold: Bool? = nil,
            startConferenceOnEnter: Bool? = nil,
            status: Twilio.ConferenceParticipant.Status? = nil,
            queueTime: String? = nil,
            uri: String? = nil
        ) {
            self.accountSid = accountSid
            self.callSid = callSid
            self.label = label
            self.callSidToCoach = callSidToCoach
            self.coaching = coaching
            self.conferenceSid = conferenceSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.endConferenceOnExit = endConferenceOnExit
            self.muted = muted
            self.hold = hold
            self.startConferenceOnEnter = startConferenceOnEnter
            self.status = status
            self.queueTime = queueTime
            self.uri = uri
        }
    }
}

extension Twilio.ConferenceParticipant.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "connecting": .connecting
            case "ringing": .ringing
            case "connected": .connected
            case "complete": .complete
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .connecting: "connecting"
        case .ringing: "ringing"
        case .connected: "connected"
        case .complete: "complete"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Twilio.ConferenceParticipant {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case connecting
        case ringing
        case connected
        case complete
        case failed
        case other(String)
    }
}
