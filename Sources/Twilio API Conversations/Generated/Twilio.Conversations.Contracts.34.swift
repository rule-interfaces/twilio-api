public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Service {
    public struct Users: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
    }
}

extension Twilio.Conversations.Path.V1.Service {
    public var users: Twilio.Conversations.Path.V1.Service.Users { .init(contract: contract, chatServiceSid: chatServiceSid) }
}

extension Twilio.Conversations.Path.V1.Service.Users {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.Users.Reply.List {
        try await self.contract.v1.services.users.list(
            chatServiceSid: self.chatServiceSid,
            TwilioConversationsContracts1.V1.Services.Users.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        identity: String,
        friendlyName: String? = nil,
        attributes: String? = nil,
        roleSid: String? = nil,
        xTwilioWebhookEnabled: TwilioConversationsContracts1.V1.Services.Users.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceUser {
        try await self.contract.v1.services.users.create(
            chatServiceSid: self.chatServiceSid,
            TwilioConversationsContracts1.V1.Services.Users.Request.CreateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioConversationsContracts1.V1.Services.Users.Request.Create(identity: identity, friendlyName: friendlyName, attributes: attributes, roleSid: roleSid)
        )
    }
}
