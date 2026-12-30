public import Coder
public import IETF_RFC_3339
public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V2.Service.User {
    public struct Channel: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let userSid: String
        package let channelSid: String
    }
}

extension Twilio.IP.Messaging.Path.V2.Service.User {
    public func channel(_ channelSid: String) -> Twilio.IP.Messaging.Path.V2.Service.User.Channel { .init(contract: contract, serviceSid: serviceSid, userSid: userSid, channelSid: channelSid) }
}

extension Twilio.IP.Messaging.Path.V2.Service.User.Channel {
    public func get() async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceUserChannel {
        try await self.contract.v2.services.users.channels.get(serviceSid: self.serviceSid, userSid: self.userSid, channelSid: self.channelSid)
    }

    public func update(
        notificationLevel: TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Request.Update.NotificationLevel? = nil,
        lastConsumedMessageIndex: Int64? = nil,
        lastConsumptionTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceUserChannel {
        try await self.contract.v2.services.users.channels.update(
            serviceSid: self.serviceSid,
            userSid: self.userSid,
            channelSid: self.channelSid,
            TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Request.Update(
                notificationLevel: notificationLevel,
                lastConsumedMessageIndex: lastConsumedMessageIndex,
                lastConsumptionTimestamp: lastConsumptionTimestamp
            )
        )
    }

    public func delete() async throws(Twilio.IP.Messaging.Failure) {
        try await self.contract.v2.services.users.channels.delete(serviceSid: self.serviceSid, userSid: self.userSid, channelSid: self.channelSid)
    }
}
