public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.PluginService {
    public struct Configuration: Sendable {
        package let contract: TwilioFlexContracts.API
        package let configurationSid: String
    }
}

extension Twilio.Flex.Path.V1.PluginService {
    public func configuration(_ configurationSid: String) -> Twilio.Flex.Path.V1.PluginService.Configuration { .init(contract: contract, configurationSid: configurationSid) }
}

extension Twilio.Flex.Path.V1.PluginService.Configuration {
    public func get(flexMetadata: String? = nil) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1PluginConfiguration {
        try await self.contract.v1.pluginService.configurations.get(
            configurationSid: self.configurationSid,
            TwilioFlexContracts.API.V1.PluginService.Configurations.Request.GetHeaders(flexMetadata: flexMetadata)
        )
    }

    public func archive(flexMetadata: String? = nil) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1PluginConfigurationArchive {
        try await self.contract.v1.pluginService.configurations.archive(
            configurationSid: self.configurationSid,
            TwilioFlexContracts.API.V1.PluginService.Configurations.Request.ArchiveHeaders(flexMetadata: flexMetadata)
        )
    }
}
