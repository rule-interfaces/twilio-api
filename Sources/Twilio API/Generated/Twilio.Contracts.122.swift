public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Transcription: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account {
    public func transcription(_ sid: String) -> Twilio.Path.Account.Transcription { .init(contract: contract, accountSid: accountSid, sid: sid) }
}

extension Twilio.Path.Account.Transcription {
    public func get() async throws(Twilio.Failure) -> Twilio.Transcription { try await self.contract.accounts.transcriptions.get(accountSid: self.accountSid, sid: self.sid) }

    public func delete() async throws(Twilio.Failure) { try await self.contract.accounts.transcriptions.delete(accountSid: self.accountSid, sid: self.sid) }
}
