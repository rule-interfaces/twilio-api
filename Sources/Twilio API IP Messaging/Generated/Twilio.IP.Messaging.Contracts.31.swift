public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V1.Service {
    public struct Roles: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
    }
}

extension Twilio.IP.Messaging.Path.V1.Service {
    public var roles: Twilio.IP.Messaging.Path.V1.Service.Roles { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.IP.Messaging.Path.V1.Service.Roles {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V1.Services.Roles.Reply.List {
        try await self.contract.v1.services.roles.list(
            serviceSid: self.serviceSid,
            TwilioIPMessagingContracts.API.V1.Services.Roles.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        friendlyName: String,
        type: TwilioIPMessagingContracts.API.V1.Services.Roles.Request.Create.TypeValue,
        permission: [String]
    ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V1ServiceRole {
        try await self.contract.v1.services.roles.create(
            serviceSid: self.serviceSid,
            TwilioIPMessagingContracts.API.V1.Services.Roles.Request.Create(friendlyName: friendlyName, type: type, permission: permission)
        )
    }
}
