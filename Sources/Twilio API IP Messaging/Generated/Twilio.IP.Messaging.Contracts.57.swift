public import Coder
public import IETF_RFC_3339
public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V2.Service.Channel {
    public struct Messages: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let channelSid: String
    }
}

extension Twilio.IP.Messaging.Path.V2.Service.Channel {
    public var messages: Twilio.IP.Messaging.Path.V2.Service.Channel.Messages { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid) }
}

extension Twilio.IP.Messaging.Path.V2.Service.Channel.Messages {
    public func list(
        order: TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Request.ListQuery.Order? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Reply.List {
        try await self.contract.v2.services.channels.messages.list(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Request.ListQuery(order: order, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        from: String? = nil,
        attributes: String? = nil,
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastUpdatedBy: String? = nil,
        body: String? = nil,
        mediaSid: String? = nil,
        xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannelMessage {
        try await self.contract.v2.services.channels.messages.create(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Request.CreateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioIPMessagingContracts.API.V2.Services.Channels.Messages.Request.Create(
                from: from,
                attributes: attributes,
                dateCreated: dateCreated,
                dateUpdated: dateUpdated,
                lastUpdatedBy: lastUpdatedBy,
                body: body,
                mediaSid: mediaSid
            )
        )
    }
}
