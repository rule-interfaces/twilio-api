public import Coder
public import IETF_RFC_3339
public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V2.Service.User {
    public struct Channel: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
        package let userSid: String
        package let channelSid: String
    }
}

extension Twilio.Chat.Path.V2.Service.User {
    public func channel(_ channelSid: String) -> Twilio.Chat.Path.V2.Service.User.Channel { .init(contract: contract, serviceSid: serviceSid, userSid: userSid, channelSid: channelSid) }
}

extension Twilio.Chat.Path.V2.Service.User.Channel {
    public func get() async throws(Twilio.Chat.Failure) -> Twilio.Chat.V2ServiceUserChannel {
        try await self.contract.v2.services.users.channels.get(serviceSid: self.serviceSid, userSid: self.userSid, channelSid: self.channelSid)
    }

    public func update(
        notificationLevel: TwilioChatContracts.API.V2.Services.Users.Channels.Request.Update.NotificationLevel? = nil,
        lastConsumedMessageIndex: Int64? = nil,
        lastConsumptionTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V2ServiceUserChannel {
        try await self.contract.v2.services.users.channels.update(
            serviceSid: self.serviceSid,
            userSid: self.userSid,
            channelSid: self.channelSid,
            TwilioChatContracts.API.V2.Services.Users.Channels.Request.Update(
                notificationLevel: notificationLevel,
                lastConsumedMessageIndex: lastConsumedMessageIndex,
                lastConsumptionTimestamp: lastConsumptionTimestamp
            )
        )
    }

    public func delete(xTwilioWebhookEnabled: TwilioChatContracts.API.V2.Services.Users.Channels.Request.DeleteHeaders.Values.XTwilioWebhookEnabled? = nil) async throws(Twilio.Chat.Failure) {
        try await self.contract.v2.services.users.channels.delete(
            serviceSid: self.serviceSid,
            userSid: self.userSid,
            channelSid: self.channelSid,
            TwilioChatContracts.API.V2.Services.Users.Channels.Request.DeleteHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled)
        )
    }
}
