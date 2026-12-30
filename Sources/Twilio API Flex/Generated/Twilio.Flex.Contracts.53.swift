public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.PluginService {
    public struct Release: Sendable {
        package let contract: TwilioFlexContracts.API
        package let sid: String
    }
}

extension Twilio.Flex.Path.V1.PluginService {
    public func release(_ sid: String) -> Twilio.Flex.Path.V1.PluginService.Release { .init(contract: contract, sid: sid) }
}

extension Twilio.Flex.Path.V1.PluginService.Release {
    public func get(flexMetadata: String? = nil) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1PluginRelease {
        try await self.contract.v1.pluginService.releases.get(sid: self.sid, TwilioFlexContracts.API.V1.PluginService.Releases.Request.GetHeaders(flexMetadata: flexMetadata))
    }
}
