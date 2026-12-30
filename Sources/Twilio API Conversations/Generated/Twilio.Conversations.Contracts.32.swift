public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Service {
    public struct ParticipantConversations: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
    }
}

extension Twilio.Conversations.Path.V1.Service {
    public var participantConversations: Twilio.Conversations.Path.V1.Service.ParticipantConversations { .init(contract: contract, chatServiceSid: chatServiceSid) }
}

extension Twilio.Conversations.Path.V1.Service.ParticipantConversations {
    public func list(
        identity: String? = nil,
        address: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.ParticipantConversations.Reply.List {
        try await self.contract.v1.services.participantConversations.list(
            chatServiceSid: self.chatServiceSid,
            TwilioConversationsContracts1.V1.Services.ParticipantConversations.Request.ListQuery(identity: identity, address: address, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
