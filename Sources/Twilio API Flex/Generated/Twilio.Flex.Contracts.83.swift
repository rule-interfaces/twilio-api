public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Interaction.Channel {
    public struct Invites: Sendable {
        package let contract: TwilioFlexContracts.API
        package let interactionSid: String
        package let channelSid: String
    }
}

extension Twilio.Flex.Path.V1.Interaction.Channel {
    public var invites: Twilio.Flex.Path.V1.Interaction.Channel.Invites { .init(contract: contract, interactionSid: interactionSid, channelSid: channelSid) }
}

extension Twilio.Flex.Path.V1.Interaction.Channel.Invites {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.Interactions.Channels.Invites.Reply.List {
        try await self.contract.v1.interactions.channels.invites.list(
            interactionSid: self.interactionSid,
            channelSid: self.channelSid,
            TwilioFlexContracts.API.V1.Interactions.Channels.Invites.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(routing: [String: String]) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InteractionChannelInvite {
        try await self.contract.v1.interactions.channels.invites.create(
            interactionSid: self.interactionSid,
            channelSid: self.channelSid,
            TwilioFlexContracts.API.V1.Interactions.Channels.Invites.Request.Create(routing: routing)
        )
    }
}
