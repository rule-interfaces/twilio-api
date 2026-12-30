public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V2 {
    public struct Credentials: Sendable {
        package let contract: TwilioChatContracts.API
    }
}

extension Twilio.Chat.Path.V2 {
    public var credentials: Twilio.Chat.Path.V2.Credentials { .init(contract: contract) }
}

extension Twilio.Chat.Path.V2.Credentials {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Chat.Failure) -> TwilioChatContracts.API.V2.Credentials.Reply.List {
        try await self.contract.v2.credentials.list(TwilioChatContracts.API.V2.Credentials.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        type: TwilioChatContracts.API.V2.Credentials.Request.Create.TypeValue,
        friendlyName: String? = nil,
        certificate: String? = nil,
        privateKey: String? = nil,
        sandbox: Bool? = nil,
        apiKey: String? = nil,
        secret: String? = nil
    ) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V2Credential {
        try await self.contract.v2.credentials.create(
            TwilioChatContracts.API.V2.Credentials.Request.Create(
                type: type,
                friendlyName: friendlyName,
                certificate: certificate,
                privateKey: privateKey,
                sandbox: sandbox,
                apiKey: apiKey,
                secret: secret
            )
        )
    }
}
