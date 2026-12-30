public import JSON
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2RcsCarrier: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var status: Twilio.Messaging.V2RcsCarrier.Status?

        public init(name: String? = nil, status: Twilio.Messaging.V2RcsCarrier.Status? = nil) {
            self.name = name
            self.status = status
        }
    }
}

extension Twilio.Messaging.V2RcsCarrier.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN": .unknown
            case "UNLAUNCHED": .unlaunched
            case "CARRIER_REVIEW": .carrierReview
            case "APPROVED": .approved
            case "REJECTED": .rejected
            case "SUSPENDED": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "UNKNOWN"
        case .unlaunched: "UNLAUNCHED"
        case .carrierReview: "CARRIER_REVIEW"
        case .approved: "APPROVED"
        case .rejected: "REJECTED"
        case .suspended: "SUSPENDED"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.V2RcsCarrier {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case unlaunched
        case carrierReview
        case approved
        case rejected
        case suspended
        case other(String)
    }
}
