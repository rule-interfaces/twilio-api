import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageCostEstimateResponse: Hashable, Sendable, JSON.Coded {
        public var currency: String?
        public var country: String?
        @Named("lookbackWindow")
        public var lookbackWindow: Twilio.Messaging.MessageCostEstimateResponse.LookbackWindow?
        public var estimates: [Twilio.Messaging.MessageCostEstimateBidLevel]?
        public var disclaimer: String?

        public init(
            currency: String? = nil,
            country: String? = nil,
            lookbackWindow: Twilio.Messaging.MessageCostEstimateResponse.LookbackWindow? = nil,
            estimates: [Twilio.Messaging.MessageCostEstimateBidLevel]? = nil,
            disclaimer: String? = nil
        ) {
            self.currency = currency
            self.country = country
            self.lookbackWindow = lookbackWindow
            self.estimates = estimates
            self.disclaimer = disclaimer
        }
    }
}

extension Twilio.Messaging.MessageCostEstimateResponse.LookbackWindow {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "L1D": .l1d
            case "L7D": .l7d
            case "L14D": .l14d
            case "L28D": .l28d
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .l1d: "L1D"
        case .l7d: "L7D"
        case .l14d: "L14D"
        case .l28d: "L28D"
        case .other(let value): value
        }
    }
}

extension Twilio.Messaging.MessageCostEstimateResponse {
    public enum LookbackWindow: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case l1d
        case l7d
        case l14d
        case l28d
        case other(String)
    }
}
