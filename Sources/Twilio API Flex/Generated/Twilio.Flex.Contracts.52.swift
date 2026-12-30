public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.PluginService.Plugin {
    public struct Version: Sendable {
        package let contract: TwilioFlexContracts.API
        package let pluginSid: String
        package let sid: String
    }
}

extension Twilio.Flex.Path.V1.PluginService.Plugin {
    public func version(_ sid: String) -> Twilio.Flex.Path.V1.PluginService.Plugin.Version { .init(contract: contract, pluginSid: pluginSid, sid: sid) }
}

extension Twilio.Flex.Path.V1.PluginService.Plugin.Version {
    public func get(flexMetadata: String? = nil) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1PluginVersion {
        try await self.contract.v1.pluginService.plugins.versions.get(
            pluginSid: self.pluginSid,
            sid: self.sid,
            TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.GetHeaders(flexMetadata: flexMetadata)
        )
    }

    public func archive(flexMetadata: String? = nil) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1PluginVersionArchive {
        try await self.contract.v1.pluginService.plugins.versions.archive(
            pluginSid: self.pluginSid,
            sid: self.sid,
            TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.ArchiveHeaders(flexMetadata: flexMetadata)
        )
    }
}
