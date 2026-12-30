public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.Recording {
    public struct Transcription: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let recordingSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account.Recording {
    public func transcription(_ sid: String) -> Twilio.Path.Account.Recording.Transcription { .init(contract: contract, accountSid: accountSid, recordingSid: recordingSid, sid: sid) }
}

extension Twilio.Path.Account.Recording.Transcription {
    public func get() async throws(Twilio.Failure) -> Twilio.RecordingTranscription {
        try await self.contract.accounts.recordings.transcriptions.get(accountSid: self.accountSid, recordingSid: self.recordingSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Failure) {
        try await self.contract.accounts.recordings.transcriptions.delete(accountSid: self.accountSid, recordingSid: self.recordingSid, sid: self.sid)
    }
}
