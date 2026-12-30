public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V1.Service.User {
    public struct Channels: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
        package let userSid: String
    }
}

extension Twilio.Chat.Path.V1.Service.User {
    public var channels: Twilio.Chat.Path.V1.Service.User.Channels { .init(contract: contract, serviceSid: serviceSid, userSid: userSid) }
}

extension Twilio.Chat.Path.V1.Service.User.Channels {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Chat.Failure) -> TwilioChatContracts.API.V1.Services.Users.Channels.Reply.List {
        try await self.contract.v1.services.users.channels.list(
            serviceSid: self.serviceSid,
            userSid: self.userSid,
            TwilioChatContracts.API.V1.Services.Users.Channels.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
