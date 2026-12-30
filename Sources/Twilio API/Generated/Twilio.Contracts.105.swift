public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Message: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let messageSid: String
    }
}

extension Twilio.Path.Account {
    public func message(_ messageSid: String) -> Twilio.Path.Account.Message { .init(contract: contract, accountSid: accountSid, messageSid: messageSid) }
}

extension Twilio.Path.Account.Message {
    public func feedback(outcome: TwilioContracts2.Accounts.Messages.Request.Feedback.Outcome? = nil) async throws(Twilio.Failure) -> Twilio.MessageFeedback {
        try await self.contract.accounts.messages.feedback(accountSid: self.accountSid, messageSid: self.messageSid, TwilioContracts2.Accounts.Messages.Request.Feedback(outcome: outcome))
    }

    public func get() async throws(Twilio.Failure) -> Twilio.Message { try await self.contract.accounts.messages.get(accountSid: self.accountSid, messageSid: self.messageSid) }

    public func update(body: String? = nil, status: String? = nil) async throws(Twilio.Failure) -> Twilio.Message {
        try await self.contract.accounts.messages.update(accountSid: self.accountSid, messageSid: self.messageSid, TwilioContracts2.Accounts.Messages.Request.Update(body: body, status: status))
    }

    public func delete() async throws(Twilio.Failure) { try await self.contract.accounts.messages.delete(accountSid: self.accountSid, messageSid: self.messageSid) }
}
