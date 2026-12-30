public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.Message {
    public struct MediaStep: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let messageSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account.Message {
    public func media(_ sid: String) -> Twilio.Path.Account.Message.MediaStep { .init(contract: contract, accountSid: accountSid, messageSid: messageSid, sid: sid) }
}

extension Twilio.Path.Account.Message.MediaStep {
    public func get() async throws(Twilio.Failure) -> Twilio.MessageMedia {
        try await self.contract.accounts.messages.media.get(accountSid: self.accountSid, messageSid: self.messageSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Failure) { try await self.contract.accounts.messages.media.delete(accountSid: self.accountSid, messageSid: self.messageSid, sid: self.sid) }
}
