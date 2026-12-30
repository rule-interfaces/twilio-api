public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1 {
    public struct AuthTokens: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path.V1 {
    public var authTokens: Twilio.Accounts.Path.V1.AuthTokens { .init(contract: contract) }
}
