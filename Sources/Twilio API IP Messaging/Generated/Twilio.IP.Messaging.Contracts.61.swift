public import Coder
public import IETF_RFC_3339
public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V2.Service.Channel {
    public struct Message: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let channelSid: String
        package let sid: String
    }
}

extension Twilio.IP.Messaging.Path.V2.Service.Channel {
    public func message(_ sid: String) -> Twilio.IP.Messaging.Path.V2.Service.Channel.Message { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid, sid: sid) }
}

extension Twilio.IP.Messaging.Path.V2.Service.Channel.Message {
    public func get() async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannelMessage {
        try await self.contract.v2.services.channels.messages.get(serviceSid: self.serviceSid, channelSid: self.channelSid, sid: self.sid)
    }

    public func update(
        body: String? = nil,
        attributes: String? = nil,
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedBy: String? = nil,
        from: String? = nil,
        xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannelMessage {
        try await self.contract.v2.services.channels.messages.update(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            sid: self.sid,
            TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Request.UpdateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Request.Update(
                body: body,
                attributes: attributes,
                dateCreated: dateCreated,
                dateUpdated: dateUpdated,
                lastUpdatedBy: lastUpdatedBy,
                from: from
            )
        )
    }

    public func delete(
        xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.IP.Messaging.Failure) {
        try await self.contract.v2.services.channels.messages.delete(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            sid: self.sid,
            TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Request.DeleteHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled)
        )
    }
}
