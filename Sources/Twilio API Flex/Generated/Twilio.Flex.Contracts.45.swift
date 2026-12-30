public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.PluginService {
    public struct Plugins: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1.PluginService {
    public var plugins: Twilio.Flex.Path.V1.PluginService.Plugins { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.PluginService.Plugins {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil,
        flexMetadata: String? = nil
    ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.PluginService.Plugins.Reply.List {
        try await self.contract.v1.pluginService.plugins.list(
            TwilioFlexContracts.API.V1.PluginService.Plugins.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken),
            TwilioFlexContracts.API.V1.PluginService.Plugins.Request.ListHeaders(flexMetadata: flexMetadata)
        )
    }

    public func create(uniqueName: String, friendlyName: String? = nil, description: String? = nil, flexMetadata: String? = nil) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1Plugin {
        try await self.contract.v1.pluginService.plugins.create(
            TwilioFlexContracts.API.V1.PluginService.Plugins.Request.CreateHeaders(flexMetadata: flexMetadata),
            TwilioFlexContracts.API.V1.PluginService.Plugins.Request.Create(uniqueName: uniqueName, friendlyName: friendlyName, description: description)
        )
    }
}
