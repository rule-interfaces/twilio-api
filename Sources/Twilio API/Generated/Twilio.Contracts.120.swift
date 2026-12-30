public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.Recording.AddOnResult {
    public struct Payload: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let recordingSid: String
        package let addOnResultSid: String
        package let payloadSid: String
    }
}

extension Twilio.Path.Account.Recording.AddOnResult {
    public func payload(_ payloadSid: String) -> Twilio.Path.Account.Recording.AddOnResult.Payload {
        .init(contract: contract, accountSid: accountSid, recordingSid: recordingSid, addOnResultSid: addOnResultSid, payloadSid: payloadSid)
    }
}

extension Twilio.Path.Account.Recording.AddOnResult.Payload {
    public func get() async throws(Twilio.Failure) -> Twilio.RecordingAddOnResultPayload {
        try await self.contract.accounts.recordings.addOnResults.payloads.get(
            accountSid: self.accountSid,
            recordingSid: self.recordingSid,
            addOnResultSid: self.addOnResultSid,
            payloadSid: self.payloadSid
        )
    }

    public func delete() async throws(Twilio.Failure) {
        try await self.contract.accounts.recordings.addOnResults.payloads.delete(
            accountSid: self.accountSid,
            recordingSid: self.recordingSid,
            addOnResultSid: self.addOnResultSid,
            payloadSid: self.payloadSid
        )
    }
}
