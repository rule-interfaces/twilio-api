public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageFeedback: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var messageSid: String?
        public var outcome: Twilio.MessageFeedback.Outcome?
        public var dateCreated: String?
        public var dateUpdated: String?
        public var uri: String?

        public init(accountSid: String? = nil, messageSid: String? = nil, outcome: Twilio.MessageFeedback.Outcome? = nil, dateCreated: String? = nil, dateUpdated: String? = nil, uri: String? = nil) {
            self.accountSid = accountSid
            self.messageSid = messageSid
            self.outcome = outcome
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.uri = uri
        }
    }
}

extension Twilio.MessageFeedback.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "confirmed": .confirmed
            case "unconfirmed": .unconfirmed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .confirmed: "confirmed"
        case .unconfirmed: "unconfirmed"
        case .other(let value): value
        }
    }
}

extension Twilio.MessageFeedback {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case confirmed
        case unconfirmed
        case other(String)
    }
}
