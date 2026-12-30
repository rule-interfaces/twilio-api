public import Twilio_API_Notify_Types

extension Twilio.Notify.Path.V1 {
    public struct Credential: Sendable {
        package let contract: TwilioNotifyContracts.API
        package let sid: String
    }
}

extension Twilio.Notify.Path.V1 {
    public func credential(_ sid: String) -> Twilio.Notify.Path.V1.Credential { .init(contract: contract, sid: sid) }
}

extension Twilio.Notify.Path.V1.Credential {
    public func get() async throws(Twilio.Notify.Failure) -> Twilio.Notify.Credential { try await self.contract.v1.credentials.get(sid: self.sid) }

    public func update(
        friendlyName: String? = nil,
        certificate: String? = nil,
        privateKey: String? = nil,
        sandbox: Bool? = nil,
        apiKey: String? = nil,
        secret: String? = nil
    ) async throws(Twilio.Notify.Failure) -> Twilio.Notify.Credential {
        try await self.contract.v1.credentials.update(
            sid: self.sid,
            TwilioNotifyContracts.API.V1.Credentials.Request.Update(friendlyName: friendlyName, certificate: certificate, privateKey: privateKey, sandbox: sandbox, apiKey: apiKey, secret: secret)
        )
    }

    public func delete() async throws(Twilio.Notify.Failure) { try await self.contract.v1.credentials.delete(sid: self.sid) }
}
