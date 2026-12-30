public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1 {
    public struct Channel: Sendable {
        package let contract: TwilioFlexContracts.API
        package let sid: String
    }
}

extension Twilio.Flex.Path.V1 {
    public func channel(_ sid: String) -> Twilio.Flex.Path.V1.Channel { .init(contract: contract, sid: sid) }
}

extension Twilio.Flex.Path.V1.Channel {
    public func get() async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1Channel { try await self.contract.v1.channels.get(sid: self.sid) }

    public func delete() async throws(Twilio.Flex.Failure) { try await self.contract.v1.channels.delete(sid: self.sid) }
}
