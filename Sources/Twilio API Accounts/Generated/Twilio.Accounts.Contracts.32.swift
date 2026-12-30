public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1 {
    public struct Credentials: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path.V1 {
    public var credentials: Twilio.Accounts.Path.V1.Credentials { .init(contract: contract) }
}
