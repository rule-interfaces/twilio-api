public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayBoleto: Hashable, Sendable, JSON.Coded {
        public var type: Twilio.Content.PayBoleto.TypeValue
        public var digitableLine: String?
        public var status: String?

        public init(type: Twilio.Content.PayBoleto.TypeValue, digitableLine: String? = nil, status: String? = nil) {
            self.type = type
            self.digitableLine = digitableLine
            self.status = status
        }
    }
}

extension Twilio.Content.PayBoleto.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ORDER_DETAILS": .orderDetails
            case "ORDER_STATUS": .orderStatus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .orderDetails: "ORDER_DETAILS"
        case .orderStatus: "ORDER_STATUS"
        case .other(let value): value
        }
    }
}

extension Twilio.Content.PayBoleto {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case orderDetails
        case orderStatus
        case other(String)
    }
}
