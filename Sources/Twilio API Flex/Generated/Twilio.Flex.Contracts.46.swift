public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.PluginService {
    public struct Releases: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1.PluginService {
    public var releases: Twilio.Flex.Path.V1.PluginService.Releases { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.PluginService.Releases {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil,
        flexMetadata: String? = nil
    ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.PluginService.Releases.Reply.List {
        try await self.contract.v1.pluginService.releases.list(
            TwilioFlexContracts.API.V1.PluginService.Releases.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken),
            TwilioFlexContracts.API.V1.PluginService.Releases.Request.ListHeaders(flexMetadata: flexMetadata)
        )
    }

    public func create(configurationId: String, flexMetadata: String? = nil) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1PluginRelease {
        try await self.contract.v1.pluginService.releases.create(
            TwilioFlexContracts.API.V1.PluginService.Releases.Request.CreateHeaders(flexMetadata: flexMetadata),
            TwilioFlexContracts.API.V1.PluginService.Releases.Request.Create(configurationId: configurationId)
        )
    }
}
