public import Twilio
import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct AvailablePhoneNumber: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let countryCode: String
    }
}

extension Twilio.Path.Account {
    public func availablePhoneNumber(_ countryCode: String) -> Twilio.Path.Account.AvailablePhoneNumber { .init(contract: contract, accountSid: accountSid, countryCode: countryCode) }
}

extension Twilio.Path.Account.AvailablePhoneNumber {
    public func get() async throws(Twilio.Failure) -> Twilio.AvailablePhoneNumberCountry {
        try await self.contract.accounts.availablePhoneNumbers.get(accountSid: self.accountSid, countryCode: self.countryCode)
    }
}
