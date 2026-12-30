public import Twilio
import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.Call {
    public struct Notification: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let callSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account.Call {
    public func notification(_ sid: String) -> Twilio.Path.Account.Call.Notification { .init(contract: contract, accountSid: accountSid, callSid: callSid, sid: sid) }
}

extension Twilio.Path.Account.Call.Notification {
    public func get() async throws(Twilio.Failure) -> Twilio.CallNotificationInstance {
        try await self.contract.accounts.calls.notifications.get(accountSid: self.accountSid, callSid: self.callSid, sid: self.sid)
    }
}
