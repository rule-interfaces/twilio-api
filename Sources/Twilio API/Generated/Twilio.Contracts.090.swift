public import Twilio
import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.Call {
    public struct SiprecStep: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let callSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account.Call {
    public func siprec(_ sid: String) -> Twilio.Path.Account.Call.SiprecStep { .init(contract: contract, accountSid: accountSid, callSid: callSid, sid: sid) }
}

extension Twilio.Path.Account.Call.SiprecStep {
    public func update() async throws(Twilio.Failure) -> Twilio.CallSiprec {
        try await self.contract.accounts.calls.siprec.update(accountSid: self.accountSid, callSid: self.callSid, sid: self.sid, TwilioContracts1.Accounts.Calls.Siprec.Request.Update())
    }
}
