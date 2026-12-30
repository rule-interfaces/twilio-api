public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V2.Service.Channel {
    public struct Invite: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let channelSid: String
        package let sid: String
    }
}

extension Twilio.IP.Messaging.Path.V2.Service.Channel {
    public func invite(_ sid: String) -> Twilio.IP.Messaging.Path.V2.Service.Channel.Invite { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid, sid: sid) }
}

extension Twilio.IP.Messaging.Path.V2.Service.Channel.Invite {
    public func get() async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannelInvite {
        try await self.contract.v2.services.channels.invites.get(serviceSid: self.serviceSid, channelSid: self.channelSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.IP.Messaging.Failure) {
        try await self.contract.v2.services.channels.invites.delete(serviceSid: self.serviceSid, channelSid: self.channelSid, sid: self.sid)
    }
}
