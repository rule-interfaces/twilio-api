public import Twilio
import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.Call {
    public struct UserDefinedMessageSubscription: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let callSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account.Call {
    public func userDefinedMessageSubscription(_ sid: String) -> Twilio.Path.Account.Call.UserDefinedMessageSubscription {
        .init(contract: contract, accountSid: accountSid, callSid: callSid, sid: sid)
    }
}

extension Twilio.Path.Account.Call.UserDefinedMessageSubscription {
    public func delete() async throws(Twilio.Failure) {
        try await self.contract.accounts.calls.userDefinedMessageSubscriptions.delete(accountSid: self.accountSid, callSid: self.callSid, sid: self.sid)
    }
}
