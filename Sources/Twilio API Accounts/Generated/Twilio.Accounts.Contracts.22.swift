public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path {
    public struct V1: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path {
    public var v1: Twilio.Accounts.Path.V1 { .init(contract: contract) }
}
