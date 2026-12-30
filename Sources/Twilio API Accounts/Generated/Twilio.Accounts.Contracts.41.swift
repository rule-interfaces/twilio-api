public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1 {
    public struct SafeList: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path.V1 {
    public var safeList: Twilio.Accounts.Path.V1.SafeList { .init(contract: contract) }
}
