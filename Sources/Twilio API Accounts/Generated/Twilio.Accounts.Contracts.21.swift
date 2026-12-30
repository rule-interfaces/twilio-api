public import Twilio_API_Accounts_Types

extension Twilio.Accounts {
    public struct Path: Sendable {
        package let contract: TwilioAccountsContracts.API

        public init(_ api: TwilioAccountsContracts.API) { contract = api }
    }
}
