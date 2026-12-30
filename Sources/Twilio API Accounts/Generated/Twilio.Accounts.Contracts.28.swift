public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1 {
    public struct Consents: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path.V1 {
    public var consents: Twilio.Accounts.Path.V1.Consents { .init(contract: contract) }
}
