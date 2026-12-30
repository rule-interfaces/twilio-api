public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Insights.QualityManagement {
    public struct Settings: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1.Insights.QualityManagement {
    public var settings: Twilio.Flex.Path.V1.Insights.QualityManagement.Settings { .init(contract: contract) }
}
