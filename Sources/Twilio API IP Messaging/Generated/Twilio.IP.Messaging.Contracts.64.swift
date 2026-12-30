public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V2.Service.User {
    public struct Bindings: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let serviceSid: String
        package let userSid: String
    }
}

extension Twilio.IP.Messaging.Path.V2.Service.User {
    public var bindings: Twilio.IP.Messaging.Path.V2.Service.User.Bindings { .init(contract: contract, serviceSid: serviceSid, userSid: userSid) }
}

extension Twilio.IP.Messaging.Path.V2.Service.User.Bindings {
    public func list(
        bindingType: [TwilioIPMessagingContracts.API.V2.Services.Users.Bindings.Request.ListQuery.BindingType]? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.IP.Messaging.Failure) -> TwilioIPMessagingContracts.API.V2.Services.Users.Bindings.Reply.List {
        try await self.contract.v2.services.users.bindings.list(
            serviceSid: self.serviceSid,
            userSid: self.userSid,
            TwilioIPMessagingContracts.API.V2.Services.Users.Bindings.Request.ListQuery(bindingType: bindingType, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
