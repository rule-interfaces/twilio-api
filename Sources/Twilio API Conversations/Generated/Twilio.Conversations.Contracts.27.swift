public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1.Service {
    public struct Bindings: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let chatServiceSid: String
    }
}

extension Twilio.Conversations.Path.V1.Service {
    public var bindings: Twilio.Conversations.Path.V1.Service.Bindings { .init(contract: contract, chatServiceSid: chatServiceSid) }
}

extension Twilio.Conversations.Path.V1.Service.Bindings {
    public func list(
        bindingType: [TwilioConversationsContracts1.V1.Services.Bindings.Request.ListQuery.BindingType]? = nil,
        identity: [String]? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.Bindings.Reply.List {
        try await self.contract.v1.services.bindings.list(
            chatServiceSid: self.chatServiceSid,
            TwilioConversationsContracts1.V1.Services.Bindings.Request.ListQuery(bindingType: bindingType, identity: identity, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
