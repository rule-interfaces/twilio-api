public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.Wireless {
    public struct Command: Sendable {
        package let contract: TwilioPreviewContracts.API
        package let sid: String
    }
}

extension Twilio.Preview.Path.Wireless {
    public func command(_ sid: String) -> Twilio.Preview.Path.Wireless.Command { .init(contract: contract, sid: sid) }
}

extension Twilio.Preview.Path.Wireless.Command {
    public func get() async throws(Twilio.Preview.Failure) -> Twilio.Preview.WirelessCommand { try await self.contract.wireless.commands.get(sid: self.sid) }
}
