public import Twilio_API_Conversations_Contracts_2

extension Twilio.Conversations.Path.V2.Conversation {
    public struct Participants: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let conversationId: String
    }
}

extension Twilio.Conversations.Path.V2.Conversation {
    public var participants: Twilio.Conversations.Path.V2.Conversation.Participants { .init(contract: contract, conversationId: conversationId) }
}

extension Twilio.Conversations.Path.V2.Conversation.Participants {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Participants.Reply.List {
        try await self.contract.v2.conversations.participants.list(
            conversationId: self.conversationId,
            TwilioConversationsContracts2.V2.Conversations.Participants.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        addresses: [TwilioConversationsContracts2.V2.Conversations.Participants.Request.Create.Addresses],
        name: String? = nil,
        type: TwilioConversationsContracts2.V2.Conversations.Participants.Request.Create.TypeValue? = nil,
        profileId: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Participants.Reply.Create {
        try await self.contract.v2.conversations.participants.create(
            conversationId: self.conversationId,
            TwilioConversationsContracts2.V2.Conversations.Participants.Request.Create(addresses: addresses, name: name, type: type, profileId: profileId)
        )
    }
}
