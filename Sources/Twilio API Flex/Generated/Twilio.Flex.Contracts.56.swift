public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Insights {
    public struct QualityManagement: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1.Insights {
    public var qualityManagement: Twilio.Flex.Path.V1.Insights.QualityManagement { .init(contract: contract) }
}
