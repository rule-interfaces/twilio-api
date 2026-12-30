public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1 {
    public struct IpCommand: Sendable {
        package let contract: TwilioSupersimContracts.API
        package let sid: String
    }
}

extension Twilio.Supersim.Path.V1 {
    public func ipCommand(_ sid: String) -> Twilio.Supersim.Path.V1.IpCommand { .init(contract: contract, sid: sid) }
}

extension Twilio.Supersim.Path.V1.IpCommand {
    public func get() async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.IpCommand { try await self.contract.v1.ipCommands.get(sid: self.sid) }
}
