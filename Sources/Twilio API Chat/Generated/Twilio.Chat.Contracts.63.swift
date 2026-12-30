public import Coder
public import IETF_RFC_3339
public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V2.Service.Channel {
    public struct Member: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
        package let channelSid: String
        package let sid: String
    }
}

extension Twilio.Chat.Path.V2.Service.Channel {
    public func member(_ sid: String) -> Twilio.Chat.Path.V2.Service.Channel.Member { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid, sid: sid) }
}

extension Twilio.Chat.Path.V2.Service.Channel.Member {
    public func get() async throws(Twilio.Chat.Failure) -> Twilio.Chat.V2ServiceChannelMember {
        try await self.contract.v2.services.channels.members.get(serviceSid: self.serviceSid, channelSid: self.channelSid, sid: self.sid)
    }

    public func update(
        roleSid: String? = nil,
        lastConsumedMessageIndex: Int64? = nil,
        lastConsumptionTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        attributes: String? = nil,
        xTwilioWebhookEnabled: TwilioChatContracts.API.V2.Services.Channels.Members.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V2ServiceChannelMember {
        try await self.contract.v2.services.channels.members.update(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            sid: self.sid,
            TwilioChatContracts.API.V2.Services.Channels.Members.Request.UpdateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioChatContracts.API.V2.Services.Channels.Members.Request.Update(
                roleSid: roleSid,
                lastConsumedMessageIndex: lastConsumedMessageIndex,
                lastConsumptionTimestamp: lastConsumptionTimestamp,
                dateCreated: dateCreated,
                dateUpdated: dateUpdated,
                attributes: attributes
            )
        )
    }

    public func delete(xTwilioWebhookEnabled: TwilioChatContracts.API.V2.Services.Channels.Members.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil) async throws(Twilio.Chat.Failure) {
        try await self.contract.v2.services.channels.members.delete(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            sid: self.sid,
            TwilioChatContracts.API.V2.Services.Channels.Members.Request.DeleteHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled)
        )
    }
}
