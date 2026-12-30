public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.PluginService.Configuration {
    public struct Plugins: Sendable {
        package let contract: TwilioFlexContracts.API
        package let configurationSid: String
    }
}

extension Twilio.Flex.Path.V1.PluginService.Configuration {
    public var plugins: Twilio.Flex.Path.V1.PluginService.Configuration.Plugins { .init(contract: contract, configurationSid: configurationSid) }
}

extension Twilio.Flex.Path.V1.PluginService.Configuration.Plugins {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil,
        flexMetadata: String? = nil
    ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Reply.List {
        try await self.contract.v1.pluginService.configurations.plugins.list(
            configurationSid: self.configurationSid,
            TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken),
            TwilioFlexContracts.API.V1.PluginService.Configurations.Plugins.Request.ListHeaders(flexMetadata: flexMetadata)
        )
    }
}
