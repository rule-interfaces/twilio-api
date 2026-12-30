public import Twilio_API_Flex_Types

extension Twilio.Flex.Path {
    public struct V2: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path {
    public var v2: Twilio.Flex.Path.V2 { .init(contract: contract) }
}
