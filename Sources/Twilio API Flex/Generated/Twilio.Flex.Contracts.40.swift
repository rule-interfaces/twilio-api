public import Twilio_API_Flex_Types

extension Twilio.Flex.Path {
    public struct V1: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path {
    public var v1: Twilio.Flex.Path.V1 { .init(contract: contract) }
}
