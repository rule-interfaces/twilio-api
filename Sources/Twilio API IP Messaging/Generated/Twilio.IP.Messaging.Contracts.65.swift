public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V2.Service.User {
    public struct Channels: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let userSid: String
    }
}

extension Twilio.IP.Messaging.Path.V2.Service.User {
    public var channels: Twilio.IP.Messaging.Path.V2.Service.User.Channels { .init(contract: contract, serviceSid: serviceSid, userSid: userSid) }
}

extension Twilio.IP.Messaging.Path.V2.Service.User.Channels {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Reply.List {
        try await self.contract.v2.services.users.channels.list(
            serviceSid: self.serviceSid,
            userSid: self.userSid,
            TwilioIPMessagingContracts.API.V2.Services.Users.Channels.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
