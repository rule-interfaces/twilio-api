public import Coder
public import IETF_RFC_3339
public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V2.Service {
    public struct Channel: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let channelSid: String
    }
}

extension Twilio.IP.Messaging.Path.V2.Service {
    public func channel(_ channelSid: String) -> Twilio.IP.Messaging.Path.V2.Service.Channel { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid) }
}

extension Twilio.IP.Messaging.Path.V2.Service.Channel {
    public func get() async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannel {
        try await self.contract.v2.services.channels.get(serviceSid: self.serviceSid, channelSid: self.channelSid)
    }

    public func update(
        friendlyName: String? = nil,
        uniqueName: String? = nil,
        attributes: String? = nil,
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBy: String? = nil,
        xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannel {
        try await self.contract.v2.services.channels.update(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioIPMessagingContracts.API.V2.Services.Channels.Request.UpdateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioIPMessagingContracts.API.V2.Services.Channels.Request.Update(
                friendlyName: friendlyName,
                uniqueName: uniqueName,
                attributes: attributes,
                dateCreated: dateCreated,
                dateUpdated: dateUpdated,
                createdBy: createdBy
            )
        )
    }

    public func delete(xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil) async throws(Twilio.IP.Messaging.Failure) {
        try await self.contract.v2.services.channels.delete(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioIPMessagingContracts.API.V2.Services.Channels.Request.DeleteHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled)
        )
    }
}
