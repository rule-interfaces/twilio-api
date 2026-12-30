public import Twilio_API_Accounts_Types

extension Twilio.Accounts.Path.V1 {
    public struct ComplianceSignals: Sendable {
        package let contract: TwilioAccountsContracts.API
    }
}

extension Twilio.Accounts.Path.V1 {
    public var complianceSignals: Twilio.Accounts.Path.V1.ComplianceSignals { .init(contract: contract) }
}
