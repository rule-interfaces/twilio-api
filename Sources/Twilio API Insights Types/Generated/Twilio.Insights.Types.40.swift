public import JSON
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CountyCarrierValue: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var carriers: [Twilio.Insights.CountyCarrierValue.Carriers]?

        public init(country: String? = nil, carriers: [Twilio.Insights.CountyCarrierValue.Carriers]? = nil) {
            self.country = country
            self.carriers = carriers
        }
    }
}

extension Twilio.Insights.CountyCarrierValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Carriers: Hashable, Sendable, JSON.Coded {
        public var carrier: String?
        public var totalCalls: Int64?
        public var blockedCalls: Int64?
        public var blockedCallsPercentage: Double?

        public init(carrier: String? = nil, totalCalls: Int64? = nil, blockedCalls: Int64? = nil, blockedCallsPercentage: Double? = nil) {
            self.carrier = carrier
            self.totalCalls = totalCalls
            self.blockedCalls = blockedCalls
            self.blockedCallsPercentage = blockedCallsPercentage
        }
    }
}
