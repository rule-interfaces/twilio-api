public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.Recording {
    public struct AddOnResult: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let recordingSid: String
        package let addOnResultSid: String
    }
}

extension Twilio.Path.Account.Recording {
    public func addOnResult(_ addOnResultSid: String) -> Twilio.Path.Account.Recording.AddOnResult {
        .init(contract: contract, accountSid: accountSid, recordingSid: recordingSid, addOnResultSid: addOnResultSid)
    }
}

extension Twilio.Path.Account.Recording.AddOnResult {
    public func get() async throws(Twilio.Failure) -> Twilio.RecordingAddOnResult {
        try await self.contract.accounts.recordings.addOnResults.get(accountSid: self.accountSid, recordingSid: self.recordingSid, addOnResultSid: self.addOnResultSid)
    }

    public func delete() async throws(Twilio.Failure) {
        try await self.contract.accounts.recordings.addOnResults.delete(accountSid: self.accountSid, recordingSid: self.recordingSid, addOnResultSid: self.addOnResultSid)
    }
}
