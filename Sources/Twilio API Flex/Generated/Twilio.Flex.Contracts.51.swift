public import Coder
public import IETF_RFC_3986
public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.PluginService.Plugin {
    public struct Versions: Sendable {
        package let contract: TwilioFlexContracts.API
        package let pluginSid: String
    }
}

extension Twilio.Flex.Path.V1.PluginService.Plugin {
    public var versions: Twilio.Flex.Path.V1.PluginService.Plugin.Versions { .init(contract: contract, pluginSid: pluginSid) }
}

extension Twilio.Flex.Path.V1.PluginService.Plugin.Versions {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil,
        flexMetadata: String? = nil
    ) async throws(Twilio.Flex.Failure) -> TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Reply.List {
        try await self.contract.v1.pluginService.plugins.versions.list(
            pluginSid: self.pluginSid,
            TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken),
            TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.ListHeaders(flexMetadata: flexMetadata)
        )
    }

    public func create(
        version: String,
        pluginUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        changelog: String? = nil,
        private: Bool? = nil,
        cliVersion: String? = nil,
        validateStatus: String? = nil,
        flexMetadata: String? = nil
    ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1PluginVersion {
        try await self.contract.v1.pluginService.plugins.versions.create(
            pluginSid: self.pluginSid,
            TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.CreateHeaders(flexMetadata: flexMetadata),
            TwilioFlexContracts.API.V1.PluginService.Plugins.Versions.Request.Create(
                version: version,
                pluginUrl: pluginUrl,
                changelog: changelog,
                private: `private`,
                cliVersion: cliVersion,
                validateStatus: validateStatus
            )
        )
    }
}
