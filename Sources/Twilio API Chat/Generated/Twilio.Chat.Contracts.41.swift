public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V1.Service.Channel {
    public struct Member: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
        package let channelSid: String
        package let sid: String
    }
}

extension Twilio.Chat.Path.V1.Service.Channel {
    public func member(_ sid: String) -> Twilio.Chat.Path.V1.Service.Channel.Member { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid, sid: sid) }
}

extension Twilio.Chat.Path.V1.Service.Channel.Member {
    public func get() async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1ServiceChannelMember {
        try await self.contract.v1.services.channels.members.get(serviceSid: self.serviceSid, channelSid: self.channelSid, sid: self.sid)
    }

    public func update(roleSid: String? = nil, lastConsumedMessageIndex: Int64? = nil) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1ServiceChannelMember {
        try await self.contract.v1.services.channels.members.update(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            sid: self.sid,
            TwilioChatContracts.API.V1.Services.Channels.Members.Request.Update(roleSid: roleSid, lastConsumedMessageIndex: lastConsumedMessageIndex)
        )
    }

    public func delete() async throws(Twilio.Chat.Failure) { try await self.contract.v1.services.channels.members.delete(serviceSid: self.serviceSid, channelSid: self.channelSid, sid: self.sid) }
}
