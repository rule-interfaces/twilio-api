public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1 {
    public struct Services: Sendable {
        package let contract: TwilioConversationsContracts.API
    }
}

extension Twilio.Conversations.Path.V1 {
    public var services: Twilio.Conversations.Path.V1.Services { .init(contract: contract) }
}

extension Twilio.Conversations.Path.V1.Services {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts1.V1.Services.Reply.List {
        try await self.contract.v1.services.list(TwilioConversationsContracts1.V1.Services.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(friendlyName: String) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1Service {
        try await self.contract.v1.services.create(TwilioConversationsContracts1.V1.Services.Request.Create(friendlyName: friendlyName))
    }
}
