public import JSON
public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Interaction.Channel {
    public struct Transfers: Sendable {
        package let contract: TwilioFlexContracts.API
        package let interactionSid: String
        package let channelSid: String
    }
}

extension Twilio.Flex.Path.V1.Interaction.Channel {
    public var transfers: Twilio.Flex.Path.V1.Interaction.Channel.Transfers { .init(contract: contract, interactionSid: interactionSid, channelSid: channelSid) }
}

extension Twilio.Flex.Path.V1.Interaction.Channel.Transfers {
    public func create(_ request: JSON) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InteractionChannelInteractionTransfer {
        try await self.contract.v1.interactions.channels.transfers.create(interactionSid: self.interactionSid, channelSid: self.channelSid, request)
    }
}
