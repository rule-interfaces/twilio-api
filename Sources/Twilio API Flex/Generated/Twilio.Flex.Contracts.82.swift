public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Interaction {
    public struct Channel: Sendable {
        package let contract: TwilioFlexContracts.API
        package let interactionSid: String
        package let channelSid: String
    }
}

extension Twilio.Flex.Path.V1.Interaction {
    public func channel(_ channelSid: String) -> Twilio.Flex.Path.V1.Interaction.Channel { .init(contract: contract, interactionSid: interactionSid, channelSid: channelSid) }
}

extension Twilio.Flex.Path.V1.Interaction.Channel {
    public func get() async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InteractionChannel {
        try await self.contract.v1.interactions.channels.get(interactionSid: self.interactionSid, channelSid: self.channelSid)
    }

    public func update(
        status: TwilioFlexContracts.API.V1.Interactions.Channels.Request.Update.Status,
        routing: [String: String]? = nil
    ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InteractionChannel {
        try await self.contract.v1.interactions.channels.update(
            interactionSid: self.interactionSid,
            channelSid: self.channelSid,
            TwilioFlexContracts.API.V1.Interactions.Channels.Request.Update(status: status, routing: routing)
        )
    }
}
