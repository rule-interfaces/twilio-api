public import JSON
public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Interaction.Channel {
    public struct Transfer: Sendable {
        package let contract: TwilioFlexContracts.API
        package let interactionSid: String
        package let channelSid: String
        package let sid: String
    }
}

extension Twilio.Flex.Path.V1.Interaction.Channel {
    public func transfer(_ sid: String) -> Twilio.Flex.Path.V1.Interaction.Channel.Transfer { .init(contract: contract, interactionSid: interactionSid, channelSid: channelSid, sid: sid) }
}

extension Twilio.Flex.Path.V1.Interaction.Channel.Transfer {
    public func get() async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InteractionChannelInteractionTransfer {
        try await self.contract.v1.interactions.channels.transfers.get(interactionSid: self.interactionSid, channelSid: self.channelSid, sid: self.sid)
    }

    public func update(_ request: JSON) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InteractionChannelInteractionTransfer {
        try await self.contract.v1.interactions.channels.transfers.update(interactionSid: self.interactionSid, channelSid: self.channelSid, sid: self.sid, request)
    }
}
