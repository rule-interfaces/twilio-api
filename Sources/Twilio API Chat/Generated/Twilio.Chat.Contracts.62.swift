public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V2.Service.Channel {
    public struct Invite: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
        package let channelSid: String
        package let sid: String
    }
}

extension Twilio.Chat.Path.V2.Service.Channel {
    public func invite(_ sid: String) -> Twilio.Chat.Path.V2.Service.Channel.Invite { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid, sid: sid) }
}

extension Twilio.Chat.Path.V2.Service.Channel.Invite {
    public func get() async throws(Twilio.Chat.Failure) -> Twilio.Chat.V2ServiceChannelInvite {
        try await self.contract.v2.services.channels.invites.get(serviceSid: self.serviceSid, channelSid: self.channelSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Chat.Failure) { try await self.contract.v2.services.channels.invites.delete(serviceSid: self.serviceSid, channelSid: self.channelSid, sid: self.sid) }
}
