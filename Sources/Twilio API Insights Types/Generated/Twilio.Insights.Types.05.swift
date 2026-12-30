public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1CallMetric: Hashable, Sendable, JSON.Coded {
        public var timestamp: String?
        public var callSid: String?
        public var accountSid: String?
        public var edge: Twilio.Insights.V1CallMetric.Edge?
        public var direction: Twilio.Insights.V1CallMetric.Direction?
        public var carrierEdge: JSON?
        public var sipEdge: JSON?
        public var sdkEdge: JSON?
        public var clientEdge: JSON?

        public init(
            timestamp: String? = nil,
            callSid: String? = nil,
            accountSid: String? = nil,
            edge: Twilio.Insights.V1CallMetric.Edge? = nil,
            direction: Twilio.Insights.V1CallMetric.Direction? = nil,
            carrierEdge: JSON? = nil,
            sipEdge: JSON? = nil,
            sdkEdge: JSON? = nil,
            clientEdge: JSON? = nil
        ) {
            self.timestamp = timestamp
            self.callSid = callSid
            self.accountSid = accountSid
            self.edge = edge
            self.direction = direction
            self.carrierEdge = carrierEdge
            self.sipEdge = sipEdge
            self.sdkEdge = sdkEdge
            self.clientEdge = clientEdge
        }
    }
}

extension Twilio.Insights.V1CallMetric.Edge {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown_edge": .unknownEdge
            case "carrier_edge": .carrierEdge
            case "sip_edge": .sipEdge
            case "sdk_edge": .sdkEdge
            case "client_edge": .clientEdge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknownEdge: "unknown_edge"
        case .carrierEdge: "carrier_edge"
        case .sipEdge: "sip_edge"
        case .sdkEdge: "sdk_edge"
        case .clientEdge: "client_edge"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1CallMetric.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "inbound": .inbound
            case "outbound": .outbound
            case "both": .both
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .inbound: "inbound"
        case .outbound: "outbound"
        case .both: "both"
        case .other(let value): value
        }
    }
}

extension Twilio.Insights.V1CallMetric {
    public enum Edge: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknownEdge
        case carrierEdge
        case sipEdge
        case sdkEdge
        case clientEdge
        case other(String)
    }
}

extension Twilio.Insights.V1CallMetric {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case inbound
        case outbound
        case both
        case other(String)
    }
}
