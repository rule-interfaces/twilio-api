public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V1.Service.Channel {
    public struct Invites: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
        package let channelSid: String
    }
}

extension Twilio.Chat.Path.V1.Service.Channel {
    public var invites: Twilio.Chat.Path.V1.Service.Channel.Invites { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid) }
}

extension Twilio.Chat.Path.V1.Service.Channel.Invites {
    public func list(
        identity: [String]? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Chat.Failure) -> TwilioChatContracts.API.V1.Services.Channels.Invites.Reply.List {
        try await self.contract.v1.services.channels.invites.list(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioChatContracts.API.V1.Services.Channels.Invites.Request.ListQuery(identity: identity, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(identity: String, roleSid: String? = nil) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1ServiceChannelInvite {
        try await self.contract.v1.services.channels.invites.create(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioChatContracts.API.V1.Services.Channels.Invites.Request.Create(identity: identity, roleSid: roleSid)
        )
    }
}
