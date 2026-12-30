public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Interaction.Channel {
    public struct Participant: Sendable {
        package let contract: TwilioFlexContracts.API
        package let interactionSid: String
        package let channelSid: String
        package let sid: String
    }
}

extension Twilio.Flex.Path.V1.Interaction.Channel {
    public func participant(_ sid: String) -> Twilio.Flex.Path.V1.Interaction.Channel.Participant { .init(contract: contract, interactionSid: interactionSid, channelSid: channelSid, sid: sid) }
}

extension Twilio.Flex.Path.V1.Interaction.Channel.Participant {
    public func update(status: TwilioFlexContracts.API.V1.Interactions.Channels.Participants.Request.Update.Status) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InteractionChannelParticipant {
        try await self.contract.v1.interactions.channels.participants.update(
            interactionSid: self.interactionSid,
            channelSid: self.channelSid,
            sid: self.sid,
            TwilioFlexContracts.API.V1.Interactions.Channels.Participants.Request.Update(status: status)
        )
    }
}
