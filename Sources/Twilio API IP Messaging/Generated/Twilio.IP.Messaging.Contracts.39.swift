public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V1.Service.Channel {
    public struct Message: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let channelSid: String
        package let sid: String
    }
}

extension Twilio.IP.Messaging.Path.V1.Service.Channel {
    public func message(_ sid: String) -> Twilio.IP.Messaging.Path.V1.Service.Channel.Message { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid, sid: sid) }
}

extension Twilio.IP.Messaging.Path.V1.Service.Channel.Message {
    public func get() async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1ServiceChannelMessage {
        try await self.contract.v1.services.channels.messages.get(serviceSid: self.serviceSid, channelSid: self.channelSid, sid: self.sid)
    }

    public func update(body: String? = nil, attributes: String? = nil) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1ServiceChannelMessage {
        try await self.contract.v1.services.channels.messages.update(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            sid: self.sid,
            TwilioIPMessagingContracts.API.V1.Services.Channels.Messages.Request.Update(body: body, attributes: attributes)
        )
    }

    public func delete() async throws(Twilio.IP.Messaging.Failure) {
        try await self.contract.v1.services.channels.messages.delete(serviceSid: self.serviceSid, channelSid: self.channelSid, sid: self.sid)
    }
}
