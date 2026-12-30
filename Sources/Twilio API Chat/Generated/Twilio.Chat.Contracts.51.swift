public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V2.Service {
    public struct Bindings: Sendable {
        package let contract: TwilioChatContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Chat.Path.V2.Service {
    public var bindings: Twilio.Chat.Path.V2.Service.Bindings { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Chat.Path.V2.Service.Bindings {
    public func list(
        bindingType: [TwilioChatContracts.API.V2.Services.Bindings.Request.ListQuery.BindingType]? = nil,
        identity: [String]? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Chat.Failure) -> TwilioChatContracts.API.V2.Services.Bindings.Reply.List {
        try await self.contract.v2.services.bindings.list(
            serviceSid: self.serviceSid,
            TwilioChatContracts.API.V2.Services.Bindings.Request.ListQuery(bindingType: bindingType, identity: identity, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
