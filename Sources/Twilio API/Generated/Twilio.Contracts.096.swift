public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.Conference {
    public struct Recording: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let conferenceSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account.Conference {
    public func recording(_ sid: String) -> Twilio.Path.Account.Conference.Recording { .init(contract: contract, accountSid: accountSid, conferenceSid: conferenceSid, sid: sid) }
}

extension Twilio.Path.Account.Conference.Recording {
    public func get() async throws(Twilio.Failure) -> Twilio.ConferenceRecording {
        try await self.contract.accounts.conferences.recordings.get(accountSid: self.accountSid, conferenceSid: self.conferenceSid, sid: self.sid)
    }

    public func update(status: TwilioContracts1.Accounts.Conferences.Recordings.Request.Update.Status, pauseBehavior: String? = nil) async throws(Twilio.Failure) -> Twilio.ConferenceRecording {
        try await self.contract.accounts.conferences.recordings.update(
            accountSid: self.accountSid,
            conferenceSid: self.conferenceSid,
            sid: self.sid,
            TwilioContracts1.Accounts.Conferences.Recordings.Request.Update(status: status, pauseBehavior: pauseBehavior)
        )
    }

    public func delete() async throws(Twilio.Failure) { try await self.contract.accounts.conferences.recordings.delete(accountSid: self.accountSid, conferenceSid: self.conferenceSid, sid: self.sid) }
}
