public import Twilio_API_IP_Messaging_Types

extension Twilio.IP.Messaging.Path.V2 {
    public struct Credential: Sendable {
        package let contract: TwilioIPMessagingContracts.API
        package let sid: String
    }
}

extension Twilio.IP.Messaging.Path.V2 {
    public func credential(_ sid: String) -> Twilio.IP.Messaging.Path.V2.Credential { .init(contract: contract, sid: sid) }
}

extension Twilio.IP.Messaging.Path.V2.Credential {
    public func get() async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2Credential { try await self.contract.v2.credentials.get(sid: self.sid) }

    public func update(
        friendlyName: String? = nil,
        certificate: String? = nil,
        privateKey: String? = nil,
        sandbox: Bool? = nil,
        apiKey: String? = nil,
        secret: String? = nil
    ) async throws(Twilio.IP.Messaging.Failure) -> Twilio.IP.Messaging.V2Credential {
        try await self.contract.v2.credentials.update(
            sid: self.sid,
            TwilioIPMessagingContracts.API.V2.Credentials.Request.Update(friendlyName: friendlyName, certificate: certificate, privateKey: privateKey, sandbox: sandbox, apiKey: apiKey, secret: secret)
        )
    }

    public func delete() async throws(Twilio.IP.Messaging.Failure) { try await self.contract.v2.credentials.delete(sid: self.sid) }
}
