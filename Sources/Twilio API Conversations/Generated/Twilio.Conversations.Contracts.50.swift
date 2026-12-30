public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.User {
    public struct Conversations: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let userSid: String
    }
}

extension Twilio.Conversations.Path.V1.User {
    public var conversations: Twilio.Conversations.Path.V1.User.Conversations { .init(contract: contract, userSid: userSid) }
}

extension Twilio.Conversations.Path.V1.User.Conversations {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Users.Conversations.Reply.List {
        try await self.contract.v1.users.conversations.list(
            userSid: self.userSid,
            TwilioConversationsContracts1.V1.Users.Conversations.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
