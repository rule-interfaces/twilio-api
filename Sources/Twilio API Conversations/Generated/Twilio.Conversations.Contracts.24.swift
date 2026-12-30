public import Twilio_API_Conversations_Contracts_1

extension Twilio.Conversations.Path.V1 {
    public struct Credential: Sendable {
        package let contract: TwilioConversationsContracts.API
        package let sid: String
    }
}

extension Twilio.Conversations.Path.V1 {
    public func credential(_ sid: String) -> Twilio.Conversations.Path.V1.Credential { .init(contract: contract, sid: sid) }
}

extension Twilio.Conversations.Path.V1.Credential {
    public func get() async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1Credential { try await self.contract.v1.credentials.get(sid: self.sid) }

    public func update(
        type: TwilioConversationsContracts1.V1.Credentials.Request.Update.TypeValue? = nil,
        friendlyName: String? = nil,
        certificate: String? = nil,
        privateKey: String? = nil,
        sandbox: Bool? = nil,
        apiKey: String? = nil,
        secret: String? = nil
    ) async throws(Twilio.Conversations.Failure) -> Twilio.Conversations.V1Credential {
        try await self.contract.v1.credentials.update(
            sid: self.sid,
            TwilioConversationsContracts1.V1.Credentials.Request.Update(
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

    public func delete() async throws(Twilio.Conversations.Failure) { try await self.contract.v1.credentials.delete(sid: self.sid) }
}
