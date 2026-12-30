public import Twilio
import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Key: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account {
    public func key(_ sid: String) -> Twilio.Path.Account.Key { .init(contract: contract, accountSid: accountSid, sid: sid) }
}

extension Twilio.Path.Account.Key {
    public func get() async throws(Twilio.Failure) -> Twilio.Key { try await self.contract.accounts.keys.get(accountSid: self.accountSid, sid: self.sid) }

    public func update(friendlyName: String? = nil) async throws(Twilio.Failure) -> Twilio.Key {
        try await self.contract.accounts.keys.update(accountSid: self.accountSid, sid: self.sid, TwilioContracts1.Accounts.Keys.Request.Update(friendlyName: friendlyName))
    }

    public func delete() async throws(Twilio.Failure) { try await self.contract.accounts.keys.delete(accountSid: self.accountSid, sid: self.sid) }
}
