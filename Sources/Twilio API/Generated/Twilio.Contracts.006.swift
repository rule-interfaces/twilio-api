public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account {
    public struct Addresses: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
    }
}

extension Twilio.Path.Account {
    public var addresses: Twilio.Path.Account.Addresses { .init(contract: contract, accountSid: accountSid) }
}

extension Twilio.Path.Account.Addresses {
    public func list(
        customerName: String? = nil,
        friendlyName: String? = nil,
        emergencyEnabled: Bool? = nil,
        isoCountry: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.Addresses.Reply.List {
        try await self.contract.accounts.addresses.list(
            accountSid: self.accountSid,
            TwilioContracts1.Accounts.Addresses.Request.ListQuery(
                customerName: customerName,
                friendlyName: friendlyName,
                emergencyEnabled: emergencyEnabled,
                isoCountry: isoCountry,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }

    public func create(
        customerName: String,
        street: String,
        city: String,
        region: String,
        postalCode: String,
        isoCountry: String,
        friendlyName: String? = nil,
        emergencyEnabled: Bool? = nil,
        autoCorrectAddress: Bool? = nil,
        streetSecondary: String? = nil
    ) async throws(Twilio.Failure) -> Twilio.Address {
        try await self.contract.accounts.addresses.create(
            accountSid: self.accountSid,
            TwilioContracts1.Accounts.Addresses.Request.Create(
                customerName: customerName,
                street: street,
                city: city,
                region: region,
                postalCode: postalCode,
                isoCountry: isoCountry,
                friendlyName: friendlyName,
                emergencyEnabled: emergencyEnabled,
                autoCorrectAddress: autoCorrectAddress,
                streetSecondary: streetSecondary
            )
        )
    }
}
