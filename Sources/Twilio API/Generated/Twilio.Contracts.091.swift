public import Twilio
import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.Call {
    public struct Stream: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let callSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account.Call {
    public func stream(_ sid: String) -> Twilio.Path.Account.Call.Stream { .init(contract: contract, accountSid: accountSid, callSid: callSid, sid: sid) }
}

extension Twilio.Path.Account.Call.Stream {
    public func update() async throws(Twilio.Failure) -> Twilio.CallStream {
        try await self.contract.accounts.calls.streams.update(accountSid: self.accountSid, callSid: self.callSid, sid: self.sid, TwilioContracts1.Accounts.Calls.Streams.Request.Update())
    }
}
