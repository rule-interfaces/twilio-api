public import Twilio
import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Address: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let addressSid: String
    }
}

extension Twilio.Path.Account {
    public func address(_ addressSid: String) -> Twilio.Path.Account.Address { .init(contract: contract, accountSid: accountSid, addressSid: addressSid) }
}

extension Twilio.Path.Account.Address {
    public func get() async throws(Twilio.Failure) -> Twilio.Address { try await self.contract.accounts.addresses.get(accountSid: self.accountSid, addressSid: self.addressSid) }

    public func update(
        friendlyName: String? = nil,
        customerName: String? = nil,
        street: String? = nil,
        city: String? = nil,
        region: String? = nil,
        postalCode: String? = nil,
        emergencyEnabled: Bool? = nil,
        autoCorrectAddress: Bool? = nil,
        streetSecondary: String? = nil
    ) async throws(Twilio.Failure) -> Twilio.Address {
        try await self.contract.accounts.addresses.update(
            accountSid: self.accountSid,
            addressSid: self.addressSid,
            TwilioContracts1.Accounts.Addresses.Request.Update(
                friendlyName: friendlyName,
                customerName: customerName,
                street: street,
                city: city,
                region: region,
                postalCode: postalCode,
                emergencyEnabled: emergencyEnabled,
                autoCorrectAddress: autoCorrectAddress,
                streetSecondary: streetSecondary
            )
        )
    }

    public func delete() async throws(Twilio.Failure) { try await self.contract.accounts.addresses.delete(accountSid: self.accountSid, addressSid: self.addressSid) }
}
