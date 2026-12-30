public import Twilio
import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Balance: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var balance: Twilio.Path.Account.Balance { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.Balance {
    public func get() async throws(Twilio.Failure) -> Twilio.Balance { try await self.contract.accounts.balance.get(accountSid: self.accountSid) }
}
