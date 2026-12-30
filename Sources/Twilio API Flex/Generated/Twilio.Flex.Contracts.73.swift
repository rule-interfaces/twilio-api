public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1 {
    public struct Interactions: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1 {
    public var interactions: Twilio.Flex.Path.V1.Interactions { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.Interactions {
    public func create(
        channel: [String: String],
        routing: [String: String]? = nil,
        interactionContextSid: String? = nil,
        webhookTtid: String? = nil
    ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1Interaction {
        try await self.contract.v1.interactions.create(
            TwilioFlexContracts.API.V1.Interactions.Request.Create(channel: channel, routing: routing, interactionContextSid: interactionContextSid, webhookTtid: webhookTtid)
        )
    }
}
