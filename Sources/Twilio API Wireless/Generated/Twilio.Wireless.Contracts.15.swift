public import Twilio_API_Wireless_Types

extension Twilio.Wireless.Path.V1 {
    public struct Command: Sendable {
        package let contract: TwilioWirelessContracts.API
        package let sid: String
    }
}

extension Twilio.Wireless.Path.V1 {
    public func command(_ sid: String) -> Twilio.Wireless.Path.V1.Command { .init(contract: contract, sid: sid) }
}

extension Twilio.Wireless.Path.V1.Command {
    public func get() async throws(Twilio.Wireless.Failure) -> Twilio.Wireless.Command { try await self.contract.v1.commands.get(sid: self.sid) }

    public func delete() async throws(Twilio.Wireless.Failure) { try await self.contract.v1.commands.delete(sid: self.sid) }
}
