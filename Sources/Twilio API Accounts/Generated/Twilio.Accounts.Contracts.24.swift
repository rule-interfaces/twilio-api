public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1.AuthTokens {
    public struct Promote: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path.V1.AuthTokens {
    public var promote: Twilio.Accounts.Path.V1.AuthTokens.Promote { .init(contract: contract) }
}

extension Twilio.Accounts.Path.V1.AuthTokens.Promote {
    public func create(suppressEmailNotification: Bool? = nil) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.AuthTokenPromotion {
        try await self.contract.v1.authTokens.promote.create(TwilioAccountsContracts.API.V1.AuthTokens.Promote.Request.Create(suppressEmailNotification: suppressEmailNotification))
    }
}
