public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Interaction.Channel {
    public struct Participants: Sendable {
        package let contract: TwilioFlexContracts.API
        package let interactionSid: String
        package let channelSid: String
    }
}

extension Twilio.Flex.Path.V1.Interaction.Channel {
    public var participants: Twilio.Flex.Path.V1.Interaction.Channel.Participants { .init(contract: contract, interactionSid: interactionSid, channelSid: channelSid) }
}

extension Twilio.Flex.Path.V1.Interaction.Channel.Participants {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.Interactions.Channels.Participants.Reply.List {
        try await self.contract.v1.interactions.channels.participants.list(
            interactionSid: self.interactionSid,
            channelSid: self.channelSid,
            TwilioFlexContracts.API.V1.Interactions.Channels.Participants.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        type: TwilioFlexContracts.API.V1.Interactions.Channels.Participants.Request.Create.TypeValue,
        mediaProperties: [String: String],
        routingProperties: [String: String]? = nil
    ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InteractionChannelParticipant {
        try await self.contract.v1.interactions.channels.participants.create(
            interactionSid: self.interactionSid,
            channelSid: self.channelSid,
            TwilioFlexContracts.API.V1.Interactions.Channels.Participants.Request.Create(type: type, mediaProperties: mediaProperties, routingProperties: routingProperties)
        )
    }
}
