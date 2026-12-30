public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V1.Service.Channel {
    public struct Messages: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
        package let channelSid: String
    }
}

extension Twilio.Chat.Path.V1.Service.Channel {
    public var messages: Twilio.Chat.Path.V1.Service.Channel.Messages { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid) }
}

extension Twilio.Chat.Path.V1.Service.Channel.Messages {
    public func list(
        order: TwilioChatContracts.API.V1.Services.Channels.Messages.Request.ListQuery.Order? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Chat.Failure) -> TwilioChatContracts.API.V1.Services.Channels.Messages.Reply.List {
        try await self.contract.v1.services.channels.messages.list(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioChatContracts.API.V1.Services.Channels.Messages.Request.ListQuery(order: order, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(body: String, from: String? = nil, attributes: String? = nil) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1ServiceChannelMessage {
        try await self.contract.v1.services.channels.messages.create(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioChatContracts.API.V1.Services.Channels.Messages.Request.Create(body: body, from: from, attributes: attributes)
        )
    }
}
