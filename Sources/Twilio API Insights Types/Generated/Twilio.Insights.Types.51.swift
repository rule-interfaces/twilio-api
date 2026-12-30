public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterruptEvent: Hashable, Sendable, JSON.Coded {
        public var type: Twilio.Insights.InterruptEvent.TypeValue?

        public init(type: Twilio.Insights.InterruptEvent.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension Twilio.Insights.InterruptEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DTMF": .dtmf
            case "SPEECH": .speech
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dtmf: "DTMF"
        case .speech: "SPEECH"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.InterruptEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dtmf
        case speech
        case other(String)
    }
}
