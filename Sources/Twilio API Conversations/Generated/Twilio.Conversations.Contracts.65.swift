public import Twilio_API_Conversations_Contracts_2

extension Twilio.Conversations.Path.V2.Conversation {
    public struct Participant: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let conversationId: String
        package let id: String
    }
}

extension Twilio.Conversations.Path.V2.Conversation {
    public func participant(_ id: String) -> Twilio.Conversations.Path.V2.Conversation.Participant { .init(contract: contract, conversationId: conversationId, id: id) }
}

extension Twilio.Conversations.Path.V2.Conversation.Participant {
    public func get() async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Participants.Reply.Get {
        try await self.contract.v2.conversations.participants.get(conversationId: self.conversationId, id: self.id)
    }

    public func update(
        name: String? = nil,
        type: TwilioConversationsContracts2.V2.Conversations.Participants.Request.Update.TypeValue? = nil,
        profileId: String? = nil,
        addresses: [TwilioConversationsContracts2.V2.Conversations.Participants.Request.Update.Addresses]? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Participants.Reply.Update {
        try await self.contract.v2.conversations.participants.update(
            conversationId: self.conversationId,
            id: self.id,
            TwilioConversationsContracts2.V2.Conversations.Participants.Request.Update(name: name, type: type, profileId: profileId, addresses: addresses)
        )
    }
}
