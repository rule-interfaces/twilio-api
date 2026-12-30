public import JSON
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskParameters: Hashable, Sendable, JSON.Coded {
        public var partnerSubId: String?

        public init(partnerSubId: String? = nil) {
            self.partnerSubId = partnerSubId
        }
    }
}
