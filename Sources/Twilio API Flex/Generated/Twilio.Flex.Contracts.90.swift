public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V2 {
    public struct Instances: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V2 {
    public var instances: Twilio.Flex.Path.V2.Instances { .init(contract: contract) }
}
