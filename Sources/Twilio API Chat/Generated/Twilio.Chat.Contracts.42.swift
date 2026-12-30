public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V1.Service.Channel {
    public struct Message: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
        package let channelSid: String
        package let sid: String
    }
}

extension Twilio.Chat.Path.V1.Service.Channel {
    public func message(_ sid: String) -> Twilio.Chat.Path.V1.Service.Channel.Message { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid, sid: sid) }
}

extension Twilio.Chat.Path.V1.Service.Channel.Message {
    public func get() async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1ServiceChannelMessage {
        try await self.contract.v1.services.channels.messages.get(serviceSid: self.serviceSid, channelSid: self.channelSid, sid: self.sid)
    }

    public func update(body: String? = nil, attributes: String? = nil) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1ServiceChannelMessage {
        try await self.contract.v1.services.channels.messages.update(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            sid: self.sid,
            TwilioChatContracts.API.V1.Services.Channels.Messages.Request.Update(body: body, attributes: attributes)
        )
    }

    public func delete() async throws(Twilio.Chat.Failure) { try await self.contract.v1.services.channels.messages.delete(serviceSid: self.serviceSid, channelSid: self.channelSid, sid: self.sid) }
}
