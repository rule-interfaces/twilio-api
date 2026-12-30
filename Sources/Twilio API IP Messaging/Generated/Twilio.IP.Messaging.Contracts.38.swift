public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V1.Service.Channel {
    public struct Member: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let channelSid: String
        package let sid: String
    }
}

extension Twilio.IP.Messaging.Path.V1.Service.Channel {
    public func member(_ sid: String) -> Twilio.IP.Messaging.Path.V1.Service.Channel.Member { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid, sid: sid) }
}

extension Twilio.IP.Messaging.Path.V1.Service.Channel.Member {
    public func get() async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1ServiceChannelMember {
        try await self.contract.v1.services.channels.members.get(serviceSid: self.serviceSid, channelSid: self.channelSid, sid: self.sid)
    }

    public func update(roleSid: String? = nil, lastConsumedMessageIndex: Int64? = nil) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1ServiceChannelMember {
        try await self.contract.v1.services.channels.members.update(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            sid: self.sid,
            TwilioIPMessagingContracts.API.V1.Services.Channels.Members.Request.Update(roleSid: roleSid, lastConsumedMessageIndex: lastConsumedMessageIndex)
        )
    }

    public func delete() async throws(Twilio.IP.Messaging.Failure) {
        try await self.contract.v1.services.channels.members.delete(serviceSid: self.serviceSid, channelSid: self.channelSid, sid: self.sid)
    }
}
