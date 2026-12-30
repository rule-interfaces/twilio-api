public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V2.Service.User {
    public struct Bindings: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
        package let userSid: String
    }
}

extension Twilio.Chat.Path.V2.Service.User {
    public var bindings: Twilio.Chat.Path.V2.Service.User.Bindings { .init(contract: contract, serviceSid: serviceSid, userSid: userSid) }
}

extension Twilio.Chat.Path.V2.Service.User.Bindings {
    public func list(
        bindingType: [TwilioChatContracts.API.V2.Services.Users.Bindings.Request.ListQuery.BindingType]? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Chat.Failure) -> TwilioChatContracts.API.V2.Services.Users.Bindings.Reply.List {
        try await self.contract.v2.services.users.bindings.list(
            serviceSid: self.serviceSid,
            userSid: self.userSid,
            TwilioChatContracts.API.V2.Services.Users.Bindings.Request.ListQuery(bindingType: bindingType, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
