public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V2 {
    public struct Instance: Sendable {
        package let contract: TwilioFlexContracts.API
        package let instanceSid: String
    }
}

extension Twilio.Flex.Path.V2 {
    public func instance(_ instanceSid: String) -> Twilio.Flex.Path.V2.Instance { .init(contract: contract, instanceSid: instanceSid) }
}
