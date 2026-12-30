public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.Call {
    public struct Payment: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let callSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account.Call {
    public func payment(_ sid: String) -> Twilio.Path.Account.Call.Payment { .init(contract: contract, accountSid: accountSid, callSid: callSid, sid: sid) }
}

extension Twilio.Path.Account.Call.Payment {
    public func update(
        idempotencyKey: String,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        capture: TwilioContracts1.Accounts.Calls.Payments.Request.Update.Capture? = nil,
        status: TwilioContracts1.Accounts.Calls.Payments.Request.Update.Status? = nil
    ) async throws(Twilio.Failure) -> Twilio.CallPayments {
        try await self.contract.accounts.calls.payments.update(
            accountSid: self.accountSid,
            callSid: self.callSid,
            sid: self.sid,
            TwilioContracts1.Accounts.Calls.Payments.Request.Update(idempotencyKey: idempotencyKey, statusCallback: statusCallback, capture: capture, status: status)
        )
    }
}
