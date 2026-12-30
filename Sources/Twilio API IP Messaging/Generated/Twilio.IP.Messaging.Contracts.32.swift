public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V1.Service {
    public struct Users: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
    }
}

extension Twilio.IP.Messaging.Path.V1.Service {
    public var users: Twilio.IP.Messaging.Path.V1.Service.Users { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.IP.Messaging.Path.V1.Service.Users {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V1.Services.Users.Reply.List {
        try await self.contract.v1.services.users.list(
            serviceSid: self.serviceSid,
            TwilioIPMessagingContracts.API.V1.Services.Users.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        identity: String,
        roleSid: String? = nil,
        attributes: String? = nil,
        friendlyName: String? = nil
    ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1ServiceUser {
        try await self.contract.v1.services.users.create(
            serviceSid: self.serviceSid,
            TwilioIPMessagingContracts.API.V1.Services.Users.Request.Create(identity: identity, roleSid: roleSid, attributes: attributes, friendlyName: friendlyName)
        )
    }
}
