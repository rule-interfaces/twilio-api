public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallWrapUpEvent: Hashable, Sendable, JSON.Coded {
        public var durationInSeconds: Int64?
        public var endStatus: Twilio.Insights.CallWrapUpEvent.EndStatus?

        public init(durationInSeconds: Int64? = nil, endStatus: Twilio.Insights.CallWrapUpEvent.EndStatus? = nil) {
            self.durationInSeconds = durationInSeconds
            self.endStatus = endStatus
        }
    }
}

extension Twilio.Insights.CallWrapUpEvent.EndStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "failure": .failure
            case "ended": .ended
            case "hung_up": .hungUp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .failure: "failure"
        case .ended: "ended"
        case .hungUp: "hung_up"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.CallWrapUpEvent {
    public enum EndStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case failure
        case ended
        case hungUp
        case other(String)
    }
}
