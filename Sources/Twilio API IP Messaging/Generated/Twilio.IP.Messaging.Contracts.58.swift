public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V2.Service.Channel {
    public struct Webhook: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let channelSid: String
        package let sid: String
    }
}

extension Twilio.IP.Messaging.Path.V2.Service.Channel {
    public func webhook(_ sid: String) -> Twilio.IP.Messaging.Path.V2.Service.Channel.Webhook { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid, sid: sid) }
}

extension Twilio.IP.Messaging.Path.V2.Service.Channel.Webhook {
    public func get() async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannelWebhook {
        try await self.contract.v2.services.channels.webhooks.get(serviceSid: self.serviceSid, channelSid: self.channelSid, sid: self.sid)
    }

    public func update(
        configurationUrl: String? = nil,
        configurationMethod: TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Update.ConfigurationMethod? = nil,
        configurationFilters: [String]? = nil,
        configurationTriggers: [String]? = nil,
        configurationFlowSid: String? = nil,
        configurationRetryCount: Int64? = nil
    ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannelWebhook {
        try await self.contract.v2.services.channels.webhooks.update(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            sid: self.sid,
            TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Update(
                configurationUrl: configurationUrl,
                configurationMethod: configurationMethod,
                configurationFilters: configurationFilters,
                configurationTriggers: configurationTriggers,
                configurationFlowSid: configurationFlowSid,
                configurationRetryCount: configurationRetryCount
            )
        )
    }

    public func delete() async throws(Twilio.IP.Messaging.Failure) {
        try await self.contract.v2.services.channels.webhooks.delete(serviceSid: self.serviceSid, channelSid: self.channelSid, sid: self.sid)
    }
}
