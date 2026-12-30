public import Twilio_API_IAM_Types

extension Twilio.IAM.Path {
    public struct V1: Sendable {
        package let contract: TwilioIAMContracts.API
    }
}

extension Twilio.IAM.Path {
    public var v1: Twilio.IAM.Path.V1 { .init(contract: contract) }
}
