public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1 {
    public struct Users: Sendable {
        package let contract: TwilioConversationsContracts.API
    }
}

extension Twilio.Conversations.Path.V1 {
    public var users: Twilio.Conversations.Path.V1.Users { .init(contract: contract) }
}

extension Twilio.Conversations.Path.V1.Users {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Users.Reply.List {
        try await self.contract.v1.users.list(TwilioConversationsContracts1.V1.Users.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        identity: String,
        friendlyName: String? = nil,
        attributes: String? = nil,
        roleSid: String? = nil,
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Users.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1User {
        try await self.contract.v1.users.create(
            TwilioConversationsContracts1.V1.Users.Request.CreateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioConversationsContracts1.V1.Users.Request.Create(identity: identity, friendlyName: friendlyName, attributes: attributes, roleSid: roleSid)
        )
    }
}
