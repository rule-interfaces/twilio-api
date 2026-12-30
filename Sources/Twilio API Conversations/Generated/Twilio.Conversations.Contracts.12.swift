public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1 {
    public struct Roles: Sendable {
        package let contract: TwilioConversationsContracts.API
    }
}

extension Twilio.Conversations.Path.V1 {
    public var roles: Twilio.Conversations.Path.V1.Roles { .init(contract: contract) }
}

extension Twilio.Conversations.Path.V1.Roles {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Roles.Reply.List {
        try await self.contract.v1.roles.list(TwilioConversationsContracts1.V1.Roles.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        friendlyName: String,
        type: TwilioConversationsContracts1.V1.Roles.Request.Create.TypeValue,
        permission: [String]
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1Role {
        try await self.contract.v1.roles.create(TwilioConversationsContracts1.V1.Roles.Request.Create(friendlyName: friendlyName, type: type, permission: permission))
    }
}
