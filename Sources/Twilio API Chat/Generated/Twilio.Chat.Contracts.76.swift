public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V3.Service {
    public struct Channel: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
        package let sid: String
    }
}

extension Twilio.Chat.Path.V3.Service {
    public func channel(_ sid: String) -> Twilio.Chat.Path.V3.Service.Channel { .init(contract: contract, serviceSid: serviceSid, sid: sid) }
}

extension Twilio.Chat.Path.V3.Service.Channel {
    public func update(
        type: TwilioChatContracts.API.V3.Services.Channels.Request.Update.TypeValue? = nil,
        messagingServiceSid: String? = nil,
        xTwilioWebhookEnabled: TwilioChatContracts.API.V3.Services.Channels.Request.UpdateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V3Channel {
        try await self.contract.v3.services.channels.update(
            serviceSid: self.serviceSid,
            sid: self.sid,
            TwilioChatContracts.API.V3.Services.Channels.Request.UpdateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioChatContracts.API.V3.Services.Channels.Request.Update(type: type, messagingServiceSid: messagingServiceSid)
        )
    }
}
