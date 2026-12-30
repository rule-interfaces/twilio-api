public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPix: Hashable, Sendable, JSON.Coded {
        public var type: Twilio.Content.PayPix.TypeValue
        public var code: String?
        public var key: String?
        public var keyType: String?
        public var status: String?

        public init(type: Twilio.Content.PayPix.TypeValue, code: String? = nil, key: String? = nil, keyType: String? = nil, status: String? = nil) {
            self.type = type
            self.code = code
            self.key = key
            self.keyType = keyType
            self.status = status
        }
    }
}

extension Twilio.Content.PayPix.TypeValue {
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

extension Twilio.Content.PayPix {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case orderDetails
        case orderStatus
        case other(String)
    }
}
