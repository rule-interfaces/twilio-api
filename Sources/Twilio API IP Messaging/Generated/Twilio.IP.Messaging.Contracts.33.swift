public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V1.Service {
    public struct Channel: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let channelSid: String
    }
}

extension Twilio.IP.Messaging.Path.V1.Service {
    public func channel(_ channelSid: String) -> Twilio.IP.Messaging.Path.V1.Service.Channel { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid) }
}

extension Twilio.IP.Messaging.Path.V1.Service.Channel {
    public func get() async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1ServiceChannel {
        try await self.contract.v1.services.channels.get(serviceSid: self.serviceSid, channelSid: self.channelSid)
    }

    public func update(friendlyName: String? = nil, uniqueName: String? = nil, attributes: String? = nil) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1ServiceChannel {
        try await self.contract.v1.services.channels.update(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioIPMessagingContracts.API.V1.Services.Channels.Request.Update(friendlyName: friendlyName, uniqueName: uniqueName, attributes: attributes)
        )
    }

    public func delete() async throws(Twilio.IP.Messaging.Failure) { try await self.contract.v1.services.channels.delete(serviceSid: self.serviceSid, channelSid: self.channelSid) }
}
