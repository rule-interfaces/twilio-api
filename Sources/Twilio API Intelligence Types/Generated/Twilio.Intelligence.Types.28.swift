public import JSON
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Trigger: Hashable, Sendable, JSON.Coded {
        public var on: Twilio.Intelligence.Trigger.On
        public var parameters: Twilio.Intelligence.Trigger.Parameters?

        public init(on: Twilio.Intelligence.Trigger.On, parameters: Twilio.Intelligence.Trigger.Parameters? = nil) {
            self.on = on
            self.parameters = parameters
        }
    }
}

extension Twilio.Intelligence.Trigger.On {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMMUNICATION": .communication
            case "CONVERSATION_END": .conversationEnd
            case "CONVERSATION_INACTIVE": .conversationInactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .communication: "COMMUNICATION"
        case .conversationEnd: "CONVERSATION_END"
        case .conversationInactive: "CONVERSATION_INACTIVE"
        case .other(let value): value
        }
    }
}

extension Twilio.Intelligence.Trigger {
    public enum On: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case communication
        case conversationEnd
        case conversationInactive
        case other(String)
    }
}

extension Twilio.Intelligence.Trigger {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var count: Int64?

        public init(count: Int64? = nil) {
            self.count = count
        }
    }
}
