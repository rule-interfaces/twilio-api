public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1.Credentials {
    public struct PublicKey: Sendable {
        package let contract: TwilioAccountsContracts.API
        package let sid: String
    }
}

extension Twilio.Accounts.Path.V1.Credentials {
    public func publicKey(_ sid: String) -> Twilio.Accounts.Path.V1.Credentials.PublicKey { .init(contract: contract, sid: sid) }
}

extension Twilio.Accounts.Path.V1.Credentials.PublicKey {
    public func get() async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.CredentialPublicKey { try await self.contract.v1.credentials.publicKeys.get(sid: self.sid) }

    public func update(friendlyName: String? = nil) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.CredentialPublicKey {
        try await self.contract.v1.credentials.publicKeys.update(sid: self.sid, TwilioAccountsContracts.API.V1.Credentials.PublicKeys.Request.Update(friendlyName: friendlyName))
    }

    public func delete() async throws(Twilio.Accounts.Failure) { try await self.contract.v1.credentials.publicKeys.delete(sid: self.sid) }
}
