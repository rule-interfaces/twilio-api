public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.Service {
    public struct ChannelSenders: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Messaging.Path.V1.Service {
    public var channelSenders: Twilio.Messaging.Path.V1.Service.ChannelSenders { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Messaging.Path.V1.Service.ChannelSenders {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V1.Services.ChannelSenders.Reply.List {
        try await self.contract.v1.services.channelSenders.list(
            serviceSid: self.serviceSid,
            TwilioMessagingContracts.API.V1.Services.ChannelSenders.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(sid: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1ServiceChannelSender {
        try await self.contract.v1.services.channelSenders.create(serviceSid: self.serviceSid, TwilioMessagingContracts.API.V1.Services.ChannelSenders.Request.Create(sid: sid))
    }
}
