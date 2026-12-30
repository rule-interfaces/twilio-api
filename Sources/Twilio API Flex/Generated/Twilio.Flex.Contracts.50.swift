public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.PluginService {
    public struct Plugin: Sendable {
        package let contract: TwilioFlexContracts.API
        package let pluginSid: String
    }
}

extension Twilio.Flex.Path.V1.PluginService {
    public func plugin(_ pluginSid: String) -> Twilio.Flex.Path.V1.PluginService.Plugin { .init(contract: contract, pluginSid: pluginSid) }
}

extension Twilio.Flex.Path.V1.PluginService.Plugin {
    public func get(flexMetadata: String? = nil) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1Plugin {
        try await self.contract.v1.pluginService.plugins.get(pluginSid: self.pluginSid, TwilioFlexContracts.API.V1.PluginService.Plugins.Request.GetHeaders(flexMetadata: flexMetadata))
    }

    public func update(friendlyName: String? = nil, description: String? = nil, flexMetadata: String? = nil) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1Plugin {
        try await self.contract.v1.pluginService.plugins.update(
            pluginSid: self.pluginSid,
            TwilioFlexContracts.API.V1.PluginService.Plugins.Request.UpdateHeaders(flexMetadata: flexMetadata),
            TwilioFlexContracts.API.V1.PluginService.Plugins.Request.Update(friendlyName: friendlyName, description: description)
        )
    }

    public func archive(flexMetadata: String? = nil) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1PluginArchive {
        try await self.contract.v1.pluginService.plugins.archive(pluginSid: self.pluginSid, TwilioFlexContracts.API.V1.PluginService.Plugins.Request.ArchiveHeaders(flexMetadata: flexMetadata))
    }
}
