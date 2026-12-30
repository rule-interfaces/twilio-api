public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1 {
    public struct SmsCommand: Sendable {
        package let contract: TwilioSupersimContracts.API
        package let sid: String
    }
}

extension Twilio.Supersim.Path.V1 {
    public func smsCommand(_ sid: String) -> Twilio.Supersim.Path.V1.SmsCommand { .init(contract: contract, sid: sid) }
}

extension Twilio.Supersim.Path.V1.SmsCommand {
    public func get() async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.SmsCommand { try await self.contract.v1.smsCommands.get(sid: self.sid) }
}
