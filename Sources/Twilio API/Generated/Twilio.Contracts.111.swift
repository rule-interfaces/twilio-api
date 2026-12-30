public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct SigningKey: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account {
    public func signingKey(_ sid: String) -> Twilio.Path.Account.SigningKey { .init(contract: contract, accountSid: accountSid, sid: sid) }
}

extension Twilio.Path.Account.SigningKey {
    public func get() async throws(Twilio.Failure) -> Twilio.SigningKey { try await self.contract.accounts.signingKeys.get(accountSid: self.accountSid, sid: self.sid) }

    public func update(friendlyName: String? = nil) async throws(Twilio.Failure) -> Twilio.SigningKey {
        try await self.contract.accounts.signingKeys.update(accountSid: self.accountSid, sid: self.sid, TwilioContracts2.Accounts.SigningKeys.Request.Update(friendlyName: friendlyName))
    }

    public func delete() async throws(Twilio.Failure) { try await self.contract.accounts.signingKeys.delete(accountSid: self.accountSid, sid: self.sid) }
}
