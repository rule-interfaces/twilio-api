public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1.Credentials {
    public struct Aws: Sendable {
        package let contract: TwilioAccountsContracts.API
        package let sid: String
    }
}

extension Twilio.Accounts.Path.V1.Credentials {
    public func aws(_ sid: String) -> Twilio.Accounts.Path.V1.Credentials.Aws { .init(contract: contract, sid: sid) }
}

extension Twilio.Accounts.Path.V1.Credentials.Aws {
    public func get() async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.CredentialAws { try await self.contract.v1.credentials.aws.get(sid: self.sid) }

    public func update(friendlyName: String? = nil) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.CredentialAws {
        try await self.contract.v1.credentials.aws.update(sid: self.sid, TwilioAccountsContracts.API.V1.Credentials.AWS.Request.Update(friendlyName: friendlyName))
    }

    public func delete() async throws(Twilio.Accounts.Failure) { try await self.contract.v1.credentials.aws.delete(sid: self.sid) }
}
