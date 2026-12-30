public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1 {
    public struct WebChannel: Sendable {
        package let contract: TwilioFlexContracts.API
        package let sid: String
    }
}

extension Twilio.Flex.Path.V1 {
    public func webChannel(_ sid: String) -> Twilio.Flex.Path.V1.WebChannel { .init(contract: contract, sid: sid) }
}

extension Twilio.Flex.Path.V1.WebChannel {
    public func get() async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1WebChannel { try await self.contract.v1.webChannels.get(sid: self.sid) }

    public func update(chatStatus: String? = nil, postEngagementData: String? = nil) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1WebChannel {
        try await self.contract.v1.webChannels.update(sid: self.sid, TwilioFlexContracts.API.V1.WebChannels.Request.Update(chatStatus: chatStatus, postEngagementData: postEngagementData))
    }

    public func delete() async throws(Twilio.Flex.Failure) { try await self.contract.v1.webChannels.delete(sid: self.sid) }
}
