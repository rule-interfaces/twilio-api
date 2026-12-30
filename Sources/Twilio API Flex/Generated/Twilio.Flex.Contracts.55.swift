public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1 {
    public struct Insights: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1 {
    public var insights: Twilio.Flex.Path.V1.Insights { .init(contract: contract) }
}
