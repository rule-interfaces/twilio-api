public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V2 {
    public struct Services: Sendable {
        package let contract: TwilioChatContracts.API
    }
}

extension Twilio.Chat.Path.V2 {
    public var services: Twilio.Chat.Path.V2.Services { .init(contract: contract) }
}

extension Twilio.Chat.Path.V2.Services {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Chat.Failure) -> TwilioChatContracts.API.V2.Services.Reply.List {
        try await self.contract.v2.services.list(TwilioChatContracts.API.V2.Services.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(friendlyName: String) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V2Service {
        try await self.contract.v2.services.create(TwilioChatContracts.API.V2.Services.Request.Create(friendlyName: friendlyName))
    }
}
