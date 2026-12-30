public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.PluginService.Configuration {
    public struct Plugin: Sendable {
        package let contract: TwilioFlexContracts.API
        package let configurationSid: String
        package let pluginSid: String
    }
}

extension Twilio.Flex.Path.V1.PluginService.Configuration {
    public func plugin(_ pluginSid: String) -> Twilio.Flex.Path.V1.PluginService.Configuration.Plugin { .init(contract: contract, configurationSid: configurationSid, pluginSid: pluginSid) }
}

extension Twilio.Flex.Path.V1.PluginService.Configuration.Plugin {
    public func get(flexMetadata: String? = nil) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1PluginConfigurationConfiguredPlugin {
        try await self.contract.v1.pluginService.configurations.plugins.get(
            configurationSid: self.configurationSid,
            pluginSid: self.pluginSid,
            TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Request.GetHeaders(flexMetadata: flexMetadata)
        )
    }
}
