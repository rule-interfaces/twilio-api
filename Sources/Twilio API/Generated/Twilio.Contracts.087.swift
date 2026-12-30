public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.Call {
    public struct Recording: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let callSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account.Call {
    public func recording(_ sid: String) -> Twilio.Path.Account.Call.Recording { .init(contract: contract, accountSid: accountSid, callSid: callSid, sid: sid) }
}

extension Twilio.Path.Account.Call.Recording {
    public func get() async throws(Twilio.Failure) -> Twilio.CallRecording { try await self.contract.accounts.calls.recordings.get(accountSid: self.accountSid, callSid: self.callSid, sid: self.sid) }

    public func update(status: TwilioContracts1.Accounts.Calls.Recordings.Request.Update.Status, pauseBehavior: String? = nil) async throws(Twilio.Failure) -> Twilio.CallRecording {
        try await self.contract.accounts.calls.recordings.update(
            accountSid: self.accountSid,
            callSid: self.callSid,
            sid: self.sid,
            TwilioContracts1.Accounts.Calls.Recordings.Request.Update(status: status, pauseBehavior: pauseBehavior)
        )
    }

    public func delete() async throws(Twilio.Failure) { try await self.contract.accounts.calls.recordings.delete(accountSid: self.accountSid, callSid: self.callSid, sid: self.sid) }
}
