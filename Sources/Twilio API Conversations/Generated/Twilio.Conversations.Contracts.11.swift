public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1 {
    public struct ParticipantConversations: Sendable {
        package let contract: TwilioConversationsContracts.API
    }
}

extension Twilio.Conversations.Path.V1 {
    public var participantConversations: Twilio.Conversations.Path.V1.ParticipantConversations { .init(contract: contract) }
}

extension Twilio.Conversations.Path.V1.ParticipantConversations {
    public func list(
        identity: String? = nil,
        address: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.ParticipantConversations.Reply.List {
        try await self.contract.v1.participantConversations.list(
            TwilioConversationsContracts1.V1.ParticipantConversations.Request.ListQuery(identity: identity, address: address, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
