public import Twilio_API_IAM_Types

extension Twilio.IAM.Path.V1 {
    public struct Roles: Sendable {
        package let contract: TwilioIAMContracts.API
    }
}

extension Twilio.IAM.Path.V1 {
    public var roles: Twilio.IAM.Path.V1.Roles { .init(contract: contract) }
}
