public import Coder
public import IETF_RFC_3339
public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V2.Service.Channel {
    public struct Members: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let channelSid: String
    }
}

extension Twilio.IP.Messaging.Path.V2.Service.Channel {
    public var members: Twilio.IP.Messaging.Path.V2.Service.Channel.Members { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid) }
}

extension Twilio.IP.Messaging.Path.V2.Service.Channel.Members {
    public func list(
        identity: [String]? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Reply.List {
        try await self.contract.v2.services.channels.members.list(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.ListQuery(identity: identity, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        identity: String,
        roleSid: String? = nil,
        lastConsumedMessageIndex: Int64? = nil,
        lastConsumptionTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        attributes: String? = nil,
        xTwilioWebhookEnabled: TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2ServiceChannelMember {
        try await self.contract.v2.services.channels.members.create(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.CreateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioIPMessagingContracts.API.V2.Services.Channels.Members.Request.Create(
                identity: identity,
                roleSid: roleSid,
                lastConsumedMessageIndex: lastConsumedMessageIndex,
                lastConsumptionTimestamp: lastConsumptionTimestamp,
                dateCreated: dateCreated,
                dateUpdated: dateUpdated,
                attributes: attributes
            )
        )
    }
}
