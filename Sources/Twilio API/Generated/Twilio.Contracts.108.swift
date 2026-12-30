public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Queue: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let queueSid: String
    }
}

extension Twilio.Path.Account {
    public func queue(_ queueSid: String) -> Twilio.Path.Account.Queue { .init(contract: contract, accountSid: accountSid, queueSid: queueSid) }
}

extension Twilio.Path.Account.Queue {
    public func get() async throws(Twilio.Failure) -> Twilio.Queue { try await self.contract.accounts.queues.get(accountSid: self.accountSid, queueSid: self.queueSid) }

    public func update(friendlyName: String? = nil, maxSize: Int64? = nil) async throws(Twilio.Failure) -> Twilio.Queue {
        try await self.contract.accounts.queues.update(
            accountSid: self.accountSid,
            queueSid: self.queueSid,
            TwilioContracts2.Accounts.Queues.Request.Update(friendlyName: friendlyName, maxSize: maxSize)
        )
    }

    public func delete() async throws(Twilio.Failure) { try await self.contract.accounts.queues.delete(accountSid: self.accountSid, queueSid: self.queueSid) }
}
