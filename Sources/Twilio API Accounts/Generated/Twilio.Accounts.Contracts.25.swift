public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1.AuthTokens {
    public struct Secondary: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path.V1.AuthTokens {
    public var secondary: Twilio.Accounts.Path.V1.AuthTokens.Secondary { .init(contract: contract) }
}

extension Twilio.Accounts.Path.V1.AuthTokens.Secondary {
    public func create(suppressEmailNotification: Bool? = nil) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.SecondaryAuthToken {
        try await self.contract.v1.authTokens.secondary.create(TwilioAccountsContracts.API.V1.AuthTokens.Secondary.Request.Create(suppressEmailNotification: suppressEmailNotification))
    }

    public func delete(suppressEmailNotification: Bool? = nil) async throws(Twilio.Accounts.Failure) {
        try await self.contract.v1.authTokens.secondary.delete(TwilioAccountsContracts.API.V1.AuthTokens.Secondary.Request.DeleteQuery(suppressEmailNotification: suppressEmailNotification))
    }
}
