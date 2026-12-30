public import Coder
public import IETF_RFC_3339
public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V2.Service {
    public struct Channel: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
        package let channelSid: String
    }
}

extension Twilio.Chat.Path.V2.Service {
    public func channel(_ channelSid: String) -> Twilio.Chat.Path.V2.Service.Channel { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid) }
}

extension Twilio.Chat.Path.V2.Service.Channel {
    public func get() async throws(Twilio.Chat.Failure) -> Twilio.Chat.V2ServiceChannel { try await self.contract.v2.services.channels.get(serviceSid: self.serviceSid, channelSid: self.channelSid) }

    public func update(
        friendlyName: String? = nil,
        uniqueName: String? = nil,
        attributes: String? = nil,
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBy: String? = nil,
        xTwilioWebhookEnabled: TwilioChatContracts.API.V2.Services.Channels.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V2ServiceChannel {
        try await self.contract.v2.services.channels.update(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioChatContracts.API.V2.Services.Channels.Request.UpdateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioChatContracts.API.V2.Services.Channels.Request.Update(
                friendlyName: friendlyName,
                uniqueName: uniqueName,
                attributes: attributes,
                dateCreated: dateCreated,
                dateUpdated: dateUpdated,
                createdBy: createdBy
            )
        )
    }

    public func delete(xTwilioWebhookEnabled: TwilioChatContracts.API.V2.Services.Channels.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil) async throws(Twilio.Chat.Failure) {
        try await self.contract.v2.services.channels.delete(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioChatContracts.API.V2.Services.Channels.Request.DeleteHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled)
        )
    }
}
