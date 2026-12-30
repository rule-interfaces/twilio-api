public import Twilio_API_IAM_Types

extension Twilio.IAM.Path.V1 {
    public struct Role: Sendable {
        package let contract: TwilioIAMContracts.API
        package let roleSid: String
    }
}

extension Twilio.IAM.Path.V1 {
    public func role(_ roleSid: String) -> Twilio.IAM.Path.V1.Role { .init(contract: contract, roleSid: roleSid) }
}
