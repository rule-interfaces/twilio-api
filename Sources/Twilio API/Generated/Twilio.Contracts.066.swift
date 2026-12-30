public import Twilio
public import Twilio_API_Contracts_1
public import Twilio_API_Types

extension Twilio.Path.Account.Address {
    public struct DependentPhoneNumbers: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let addressSid: String
    }
}

extension Twilio.Path.Account.Address {
    public var dependentPhoneNumbers: Twilio.Path.Account.Address.DependentPhoneNumbers { .init(contract: contract, accountSid: accountSid, addressSid: addressSid) }
}

extension Twilio.Path.Account.Address.DependentPhoneNumbers {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.Addresses.DependentPhoneNumbers.Reply.List {
        try await self.contract.accounts.addresses.dependentPhoneNumbers.list(
            accountSid: self.accountSid,
            addressSid: self.addressSid,
            TwilioContracts1.Accounts.Addresses.DependentPhoneNumbers.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
