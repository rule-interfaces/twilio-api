public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Interaction {
    public struct Channels: Sendable {
        package let contract: TwilioFlexContracts.API
        package let interactionSid: String
    }
}

extension Twilio.Flex.Path.V1.Interaction {
    public var channels: Twilio.Flex.Path.V1.Interaction.Channels { .init(contract: contract, interactionSid: interactionSid) }
}

extension Twilio.Flex.Path.V1.Interaction.Channels {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.Interactions.Channels.Reply.List {
        try await self.contract.v1.interactions.channels.list(
            interactionSid: self.interactionSid,
            TwilioFlexContracts.API.V1.Interactions.Channels.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
