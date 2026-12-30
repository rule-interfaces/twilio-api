public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V3 {
    public struct MessageCostEstimate: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path.V3 {
    public var messageCostEstimate: Twilio.Messaging.Path.V3.MessageCostEstimate { .init(contract: contract) }
}

extension Twilio.Messaging.Path.V3.MessageCostEstimate {
    public func get(
        country: String,
        lookbackWindow: TwilioMessagingContracts.API.V3.MessageCostEstimate.Request.GetQuery.LookbackWindow
    ) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.MessageCostEstimateResponse {
        try await self.contract.v3.messageCostEstimate.get(TwilioMessagingContracts.API.V3.MessageCostEstimate.Request.GetQuery(country: country, lookbackWindow: lookbackWindow))
    }
}
