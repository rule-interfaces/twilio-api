public import Twilio_API_Chat_Types

extension Twilio.Chat.Path.V1 {
    public struct Credential: Sendable {
        package let contract: TwilioChatContracts.API
        package let sid: String
    }
}

extension Twilio.Chat.Path.V1 {
    public func credential(_ sid: String) -> Twilio.Chat.Path.V1.Credential { .init(contract: contract, sid: sid) }
}

extension Twilio.Chat.Path.V1.Credential {
    public func get() async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1Credential { try await self.contract.v1.credentials.get(sid: self.sid) }

    public func update(
        friendlyName: String? = nil,
        certificate: String? = nil,
        privateKey: String? = nil,
        sandbox: Bool? = nil,
        apiKey: String? = nil,
        secret: String? = nil
    ) async throws(Twilio.Chat.Failure) -> Twilio.Chat.V1Credential {
        try await self.contract.v1.credentials.update(
            sid: self.sid,
            TwilioChatContracts.API.V1.Credentials.Request.Update(friendlyName: friendlyName, certificate: certificate, privateKey: privateKey, sandbox: sandbox, apiKey: apiKey, secret: secret)
        )
    }

    public func delete() async throws(Twilio.Chat.Failure) { try await self.contract.v1.credentials.delete(sid: self.sid) }
}
