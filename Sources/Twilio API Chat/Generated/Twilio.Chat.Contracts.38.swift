public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V1.Service.Channel {
    public struct Members: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
        package let channelSid: String
    }
}

extension Twilio.Chat.Path.V1.Service.Channel {
    public var members: Twilio.Chat.Path.V1.Service.Channel.Members { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid) }
}

extension Twilio.Chat.Path.V1.Service.Channel.Members {
    public func list(
        identity: [String]? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Chat.Failure) -> TwilioChatContracts.API.V1.Services.Channels.Members.Reply.List {
        try await self.contract.v1.services.channels.members.list(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioChatContracts.API.V1.Services.Channels.Members.Request.ListQuery(identity: identity, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(identity: String, roleSid: String? = nil) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1ServiceChannelMember {
        try await self.contract.v1.services.channels.members.create(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioChatContracts.API.V1.Services.Channels.Members.Request.Create(identity: identity, roleSid: roleSid)
        )
    }
}
