public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Service {
    public struct Roles: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
    }
}

extension Twilio.Conversations.Path.V1.Service {
    public var roles: Twilio.Conversations.Path.V1.Service.Roles { .init(contract: contract, chatServiceSid: chatServiceSid) }
}

extension Twilio.Conversations.Path.V1.Service.Roles {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.Roles.Reply.List {
        try await self.contract.v1.services.roles.list(
            chatServiceSid: self.chatServiceSid,
            TwilioConversationsContracts1.V1.Services.Roles.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        friendlyName: String,
        type: TwilioConversationsContracts1.V1.Services.Roles.Request.Create.TypeValue,
        permission: [String]
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1ServiceRole {
        try await self.contract.v1.services.roles.create(
            chatServiceSid: self.chatServiceSid,
            TwilioConversationsContracts1.V1.Services.Roles.Request.Create(friendlyName: friendlyName, type: type, permission: permission)
        )
    }
}
