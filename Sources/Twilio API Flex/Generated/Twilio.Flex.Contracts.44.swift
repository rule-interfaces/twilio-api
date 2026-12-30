public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.PluginService {
    public struct Configurations: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1.PluginService {
    public var configurations: Twilio.Flex.Path.V1.PluginService.Configurations { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.PluginService.Configurations {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil,
        flexMetadata: String? = nil
    ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.PluginService.Configurations.Reply.List {
        try await self.contract.v1.pluginService.configurations.list(
            TwilioFlexContracts.API.V1.PluginService.Configurations.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken),
            TwilioFlexContracts.API.V1.PluginService.Configurations.Request.ListHeaders(flexMetadata: flexMetadata)
        )
    }

    public func create(
        name: String,
        plugins: [[String: String]]? = nil,
        description: String? = nil,
        flexMetadata: String? = nil
    ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1PluginConfiguration {
        try await self.contract.v1.pluginService.configurations.create(
            TwilioFlexContracts.API.V1.PluginService.Configurations.Request.CreateHeaders(flexMetadata: flexMetadata),
            TwilioFlexContracts.API.V1.PluginService.Configurations.Request.Create(name: name, plugins: plugins, description: description)
        )
    }
}
