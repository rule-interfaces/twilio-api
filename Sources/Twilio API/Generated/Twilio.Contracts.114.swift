public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Recording: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let recordingSid: String
    }
}

extension Twilio.Path.Account {
    public func recording(_ recordingSid: String) -> Twilio.Path.Account.Recording { .init(contract: contract, accountSid: accountSid, recordingSid: recordingSid) }
}

extension Twilio.Path.Account.Recording {
    public func get(includeSoftDeleted: Bool? = nil) async throws(Twilio.Failure) -> Twilio.Recording {
        try await self.contract.accounts.recordings.get(
            accountSid: self.accountSid,
            recordingSid: self.recordingSid,
            TwilioContracts2.Accounts.Recordings.Request.GetQuery(includeSoftDeleted: includeSoftDeleted)
        )
    }

    public func delete() async throws(Twilio.Failure) { try await self.contract.accounts.recordings.delete(accountSid: self.accountSid, recordingSid: self.recordingSid) }
}
