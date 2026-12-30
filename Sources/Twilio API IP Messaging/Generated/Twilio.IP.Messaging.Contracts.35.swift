public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V1.Service.Channel {
    public struct Members: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let channelSid: String
    }
}

extension Twilio.IP.Messaging.Path.V1.Service.Channel {
    public var members: Twilio.IP.Messaging.Path.V1.Service.Channel.Members { .init(contract: contract, serviceSid: serviceSid, channelSid: channelSid) }
}

extension Twilio.IP.Messaging.Path.V1.Service.Channel.Members {
    public func list(
        identity: [String]? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V1.Services.Channels.Members.Reply.List {
        try await self.contract.v1.services.channels.members.list(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioIPMessagingContracts.API.V1.Services.Channels.Members.Request.ListQuery(identity: identity, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(identity: String, roleSid: String? = nil) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1ServiceChannelMember {
        try await self.contract.v1.services.channels.members.create(
            serviceSid: self.serviceSid,
            channelSid: self.channelSid,
            TwilioIPMessagingContracts.API.V1.Services.Channels.Members.Request.Create(identity: identity, roleSid: roleSid)
        )
    }
}
