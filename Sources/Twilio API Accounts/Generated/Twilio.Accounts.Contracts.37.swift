public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1 {
    public struct Messaging: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path.V1 {
    public var messaging: Twilio.Accounts.Path.V1.Messaging { .init(contract: contract) }
}
