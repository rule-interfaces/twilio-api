public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct OutgoingCallerId: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account {
    public func outgoingCallerId(_ sid: String) -> Twilio.Path.Account.OutgoingCallerId { .init(contract: contract, accountSid: accountSid, sid: sid) }
}

extension Twilio.Path.Account.OutgoingCallerId {
    public func get() async throws(Twilio.Failure) -> Twilio.OutgoingCallerId { try await self.contract.accounts.outgoingCallerIds.get(accountSid: self.accountSid, sid: self.sid) }

    public func update(friendlyName: String? = nil) async throws(Twilio.Failure) -> Twilio.OutgoingCallerId {
        try await self.contract.accounts.outgoingCallerIds.update(accountSid: self.accountSid, sid: self.sid, TwilioContracts2.Accounts.OutgoingCallerIds.Request.Update(friendlyName: friendlyName))
    }

    public func delete() async throws(Twilio.Failure) { try await self.contract.accounts.outgoingCallerIds.delete(accountSid: self.accountSid, sid: self.sid) }
}
