public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Call: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let callSid: String
    }
}

extension Twilio.Path.Account {
    public func call(_ callSid: String) -> Twilio.Path.Account.Call { .init(contract: contract, accountSid: accountSid, callSid: callSid) }
}

extension Twilio.Path.Account.Call {
    public func createUserDefinedMessage(content: String, idempotencyKey: String? = nil) async throws(Twilio.Failure) -> Twilio.CallUserDefinedMessage {
        try await self.contract.accounts.calls.createUserDefinedMessage(
            accountSid: self.accountSid,
            callSid: self.callSid,
            TwilioContracts1.Accounts.Calls.Request.CreateUserDefinedMessage(content: content, idempotencyKey: idempotencyKey)
        )
    }

    public func get() async throws(Twilio.Failure) -> Twilio.Call { try await self.contract.accounts.calls.get(accountSid: self.accountSid, callSid: self.callSid) }

    public func update(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        method: TwilioContracts1.Accounts.Calls.Request.Update.Method? = nil,
        status: TwilioContracts1.Accounts.Calls.Request.Update.Status? = nil,
        fallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        fallbackMethod: TwilioContracts1.Accounts.Calls.Request.Update.FallbackMethod? = nil,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallbackMethod: TwilioContracts1.Accounts.Calls.Request.Update.StatusCallbackMethod? = nil,
        twiml: String? = nil,
        timeLimit: Int64? = nil
    ) async throws(Twilio.Failure) -> Twilio.Call {
        try await self.contract.accounts.calls.update(
            accountSid: self.accountSid,
            callSid: self.callSid,
            TwilioContracts1.Accounts.Calls.Request.Update(
                url: url,
                method: method,
                status: status,
                fallbackUrl: fallbackUrl,
                fallbackMethod: fallbackMethod,
                statusCallback: statusCallback,
                statusCallbackMethod: statusCallbackMethod,
                twiml: twiml,
                timeLimit: timeLimit
            )
        )
    }

    public func delete() async throws(Twilio.Failure) { try await self.contract.accounts.calls.delete(accountSid: self.accountSid, callSid: self.callSid) }
}
