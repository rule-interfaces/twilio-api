public import Twilio_API_Conversations_Contracts_2

extension Twilio.Conversations.Path.V2 {
    public struct Conversations: Sendable {
        package let contract: TwilioConversationsContracts.API
    }
}

extension Twilio.Conversations.Path.V2 {
    public var conversations: Twilio.Conversations.Path.V2.Conversations { .init(contract: contract) }
}

extension Twilio.Conversations.Path.V2.Conversations {
    public func list(
        status: [TwilioConversationsContracts2.V2.Conversations.Request.ListQuery.Status]? = nil,
        channelId: String? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Reply.List {
        try await self.contract.v2.conversations.list(TwilioConversationsContracts2.V2.Conversations.Request.ListQuery(status: status, channelId: channelId, pageSize: pageSize, pageToken: pageToken))
    }

    public func create(
        configurationId: String? = nil,
        name: String? = nil,
        configuration: TwilioConversationsContracts2.V2.Conversations.Request.Create.Configuration? = nil,
        participants: [TwilioConversationsContracts2.V2.Conversations.Request.Create.Participants]? = nil,
        metadata: [String: String]? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.Conversations.Reply.Create {
        try await self.contract.v2.conversations.create(
            TwilioConversationsContracts2.V2.Conversations.Request.Create(configurationId: configurationId, name: name, configuration: configuration, participants: participants, metadata: metadata)
        )
    }
}
