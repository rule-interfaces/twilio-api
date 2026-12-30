public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V2.Service {
    public struct Roles: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Chat.Path.V2.Service {
    public var roles: Twilio.Chat.Path.V2.Service.Roles { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Chat.Path.V2.Service.Roles {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Chat.Failure) -> TwilioChatContracts.API.V2.Services.Roles.Reply.List {
        try await self.contract.v2.services.roles.list(serviceSid: self.serviceSid, TwilioChatContracts.API.V2.Services.Roles.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        friendlyName: String,
        type: TwilioChatContracts.API.V2.Services.Roles.Request.Create.TypeValue,
        permission: [String]
    ) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V2ServiceRole {
        try await self.contract.v2.services.roles.create(
            serviceSid: self.serviceSid,
            TwilioChatContracts.API.V2.Services.Roles.Request.Create(friendlyName: friendlyName, type: type, permission: permission)
        )
    }
}
