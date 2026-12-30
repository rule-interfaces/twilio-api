public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1 {
    public struct Contacts: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path.V1 {
    public var contacts: Twilio.Accounts.Path.V1.Contacts { .init(contract: contract) }
}
