public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1 {
    public struct PluginService: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1 {
    public var pluginService: Twilio.Flex.Path.V1.PluginService { .init(contract: contract) }
}
