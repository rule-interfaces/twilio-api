public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V2.Service {
    public struct Users: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Chat.Path.V2.Service {
    public var users: Twilio.Chat.Path.V2.Service.Users { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Chat.Path.V2.Service.Users {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Chat.Failure) -> TwilioChatContracts.API.V2.Services.Users.Reply.List {
        try await self.contract.v2.services.users.list(serviceSid: self.serviceSid, TwilioChatContracts.API.V2.Services.Users.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        identity: String,
        roleSid: String? = nil,
        attributes: String? = nil,
        friendlyName: String? = nil,
        xTwilioWebhookEnabled: TwilioChatContracts.API.V2.Services.Users.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V2ServiceUser {
        try await self.contract.v2.services.users.create(
            serviceSid: self.serviceSid,
            TwilioChatContracts.API.V2.Services.Users.Request.CreateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioChatContracts.API.V2.Services.Users.Request.Create(identity: identity, roleSid: roleSid, attributes: attributes, friendlyName: friendlyName)
        )
    }
}
