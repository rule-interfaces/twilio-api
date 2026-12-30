public import Coder
public import IETF_RFC_3339
public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V2.Service {
    public struct Channels: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Chat.Path.V2.Service {
    public var channels: Twilio.Chat.Path.V2.Service.Channels { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Chat.Path.V2.Service.Channels {
    public func list(
        type: [TwilioChatContracts.API.V2.Services.Channels.Request.ListQuery.TypeValue]? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Chat.Failure) -> TwilioChatContracts.API.V2.Services.Channels.Reply.List {
        try await self.contract.v2.services.channels.list(
            serviceSid: self.serviceSid,
            TwilioChatContracts.API.V2.Services.Channels.Request.ListQuery(type: type, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        friendlyName: String? = nil,
        uniqueName: String? = nil,
        attributes: String? = nil,
        type: TwilioChatContracts.API.V2.Services.Channels.Request.Create.TypeValue? = nil,
        dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdBy: String? = nil,
        xTwilioWebhookEnabled: TwilioChatContracts.API.V2.Services.Channels.Request.CreateHeaders.Values.XTwilioWebhookEnabled? = nil
    ) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V2ServiceChannel {
        try await self.contract.v2.services.channels.create(
            serviceSid: self.serviceSid,
            TwilioChatContracts.API.V2.Services.Channels.Request.CreateHeaders(xTwilioWebhookEnabled: xTwilioWebhookEnabled),
            TwilioChatContracts.API.V2.Services.Channels.Request.Create(
                friendlyName: friendlyName,
                uniqueName: uniqueName,
                attributes: attributes,
                type: type,
                dateCreated: dateCreated,
                dateUpdated: dateUpdated,
                createdBy: createdBy
            )
        )
    }
}
