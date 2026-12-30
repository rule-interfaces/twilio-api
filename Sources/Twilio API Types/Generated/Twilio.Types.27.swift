public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conference: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var apiVersion: String?
        public var friendlyName: String?
        public var region: String?
        public var sid: String?
        public var status: Twilio.Conference.Status?
        public var uri: String?
        public var subresourceUris: JSON?
        public var reasonConferenceEnded: Twilio.Conference.ReasonConferenceEnded?
        public var callSidEndingConference: String?

        public init(
            accountSid: String? = nil,
            dateCreated: String? = nil,
            dateUpdated: String? = nil,
            apiVersion: String? = nil,
            friendlyName: String? = nil,
            region: String? = nil,
            sid: String? = nil,
            status: Twilio.Conference.Status? = nil,
            uri: String? = nil,
            subresourceUris: JSON? = nil,
            reasonConferenceEnded: Twilio.Conference.ReasonConferenceEnded? = nil,
            callSidEndingConference: String? = nil
        ) {
            self.accountSid = accountSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.apiVersion = apiVersion
            self.friendlyName = friendlyName
            self.region = region
            self.sid = sid
            self.status = status
            self.uri = uri
            self.subresourceUris = subresourceUris
            self.reasonConferenceEnded = reasonConferenceEnded
            self.callSidEndingConference = callSidEndingConference
        }
    }
}

extension Twilio.Conference.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "init": .`init`
            case "in-progress": .inProgress
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`init`: "init"
        case .inProgress: "in-progress"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Twilio.Conference.ReasonConferenceEnded {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "conference-ended-via-api": .conferenceEndedViaApi
            case "participant-with-end-conference-on-exit-left": .participantWithEndConferenceOnExitLeft
            case "participant-with-end-conference-on-exit-kicked": .participantWithEndConferenceOnExitKicked
            case "last-participant-kicked": .lastParticipantKicked
            case "last-participant-left": .lastParticipantLeft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conferenceEndedViaApi: "conference-ended-via-api"
        case .participantWithEndConferenceOnExitLeft: "participant-with-end-conference-on-exit-left"
        case .participantWithEndConferenceOnExitKicked: "participant-with-end-conference-on-exit-kicked"
        case .lastParticipantKicked: "last-participant-kicked"
        case .lastParticipantLeft: "last-participant-left"
        case .other(let value): value
        }
    }
}

extension Twilio.Conference {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `init`
        case inProgress
        case completed
        case other(String)
    }
}

extension Twilio.Conference {
    public enum ReasonConferenceEnded: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conferenceEndedViaApi
        case participantWithEndConferenceOnExitLeft
        case participantWithEndConferenceOnExitKicked
        case lastParticipantKicked
        case lastParticipantLeft
        case other(String)
    }
}
