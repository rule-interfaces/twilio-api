public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Notification: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let sid: String
    }
}

extension Twilio.Path.Account {
    public func notification(_ sid: String) -> Twilio.Path.Account.Notification { .init(contract: contract, accountSid: accountSid, sid: sid) }
}

extension Twilio.Path.Account.Notification {
    public func get() async throws(Twilio.Failure) -> Twilio.NotificationInstance { try await self.contract.accounts.notifications.get(accountSid: self.accountSid, sid: self.sid) }
}
