public import Twilio_API_IAM_Types

extension Twilio.IAM.Path.V1 {
    public struct Account: Sendable {
        package let contract: TwilioIAMContracts.API
    }
}

extension Twilio.IAM.Path.V1 {
    public var account: Twilio.IAM.Path.V1.Account { .init(contract: contract) }
}
