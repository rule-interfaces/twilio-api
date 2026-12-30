public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V2.Service.Channel {
    public struct Webhooks: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let channelSid: String
    }
}

extension Twilio.IP.Messaging.Path.V2.Service.Channel {
    public var webhooks: Twilio.IP.Messaging.Path.V2.Service.Channel.Webhooks { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid) }
}

extension Twilio.IP.Messaging.Path.V2.Service.Channel.Webhooks {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Reply.List {
        try await self.contract.v2.services.channels.webhooks.list(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        type: TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Create.TypeValue,
        configurationUrl: String? = nil,
        configurationMethod: TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Create.ConfigurationMethod? = nil,
        configurationFilters: [String]? = nil,
        configurationTriggers: [String]? = nil,
        configurationFlowSid: String? = nil,
        configurationRetryCount: Int64? = nil
    ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannelWebhook {
        try await self.contract.v2.services.channels.webhooks.create(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioIPMessagingContracts.API.V2.Services.Channels.Webhooks.Request.Create(
                type: type,
                configurationUrl: configurationUrl,
                configurationMethod: configurationMethod,
                configurationFilters: configurationFilters,
                configurationTriggers: configurationTriggers,
                configurationFlowSid: configurationFlowSid,
                configurationRetryCount: configurationRetryCount
            )
        )
    }
}
