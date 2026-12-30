public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1.SafeList {
    public struct Numbers: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path.V1.SafeList {
    public var numbers: Twilio.Accounts.Path.V1.SafeList.Numbers { .init(contract: contract) }
}

extension Twilio.Accounts.Path.V1.SafeList.Numbers {
    public func get(phoneNumber: String? = nil) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.Safelist {
        try await self.contract.v1.safeList.numbers.get(TwilioAccountsContracts.API.V1.SafeList.Numbers.Request.GetQuery(phoneNumber: phoneNumber))
    }

    public func create(phoneNumber: String) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.Safelist {
        try await self.contract.v1.safeList.numbers.create(TwilioAccountsContracts.API.V1.SafeList.Numbers.Request.Create(phoneNumber: phoneNumber))
    }

    public func delete(phoneNumber: String? = nil) async throws(Twilio.Accounts.Failure) {
        try await self.contract.v1.safeList.numbers.delete(TwilioAccountsContracts.API.V1.SafeList.Numbers.Request.DeleteQuery(phoneNumber: phoneNumber))
    }
}
