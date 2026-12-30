import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageCostEstimateBidLevel: Hashable, Sendable, JSON.Coded {
        @Named("bidAmount")
        public var bidAmount: Int64?
        @Named("targetedUsers")
        public var targetedUsers: Int64?
        @Named("estimatedDeliveries")
        public var estimatedDeliveries: Twilio.Messaging.MessageCostEstimateRange?
        @Named("estimatedCost")
        public var estimatedCost: Twilio.Messaging.MessageCostEstimateRange?

        public init(
            bidAmount: Int64? = nil,
            targetedUsers: Int64? = nil,
            estimatedDeliveries: Twilio.Messaging.MessageCostEstimateRange? = nil,
            estimatedCost: Twilio.Messaging.MessageCostEstimateRange? = nil
        ) {
            self.bidAmount = bidAmount
            self.targetedUsers = targetedUsers
            self.estimatedDeliveries = estimatedDeliveries
            self.estimatedCost = estimatedCost
        }
    }
}
