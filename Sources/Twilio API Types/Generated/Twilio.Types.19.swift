public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallRealtimeTranscription: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var callSid: String?
        public var name: String?
        public var status: Twilio.CallRealtimeTranscription.Status?
        public var dateUpdated: String?
        public var uri: String?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            callSid: String? = nil,
            name: String? = nil,
            status: Twilio.CallRealtimeTranscription.Status? = nil,
            dateUpdated: String? = nil,
            uri: String? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.callSid = callSid
            self.name = name
            self.status = status
            self.dateUpdated = dateUpdated
            self.uri = uri
        }
    }
}

extension Twilio.CallRealtimeTranscription.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in-progress": .inProgress
            case "stopped": .stopped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in-progress"
        case .stopped: "stopped"
        case .other(let value): value
        }
    }
}

extension Twilio.CallRealtimeTranscription {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case stopped
        case other(String)
    }
}
