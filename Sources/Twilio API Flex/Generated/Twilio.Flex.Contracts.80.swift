public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1 {
    public struct Interaction: Sendable {
        package let contract: TwilioFlexContracts.API
        package let interactionSid: String
    }
}

extension Twilio.Flex.Path.V1 {
    public func interaction(_ interactionSid: String) -> Twilio.Flex.Path.V1.Interaction { .init(contract: contract, interactionSid: interactionSid) }
}

extension Twilio.Flex.Path.V1.Interaction {
    public func get() async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1Interaction { try await self.contract.v1.interactions.get(interactionSid: self.interactionSid) }

    public func update(webhookTtid: String? = nil) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1Interaction {
        try await self.contract.v1.interactions.update(interactionSid: self.interactionSid, TwilioFlexContracts.API.V1.Interactions.Request.Update(webhookTtid: webhookTtid))
    }
}
