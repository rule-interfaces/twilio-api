public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1.Porting {
    public struct PortInStep: Sendable {
        package let contract: TwilioNumbersContracts.API
        package let portInRequestSid: String
    }
}

extension Twilio.Numbers.Path.V1.Porting {
    public func portIn(_ portInRequestSid: String) -> Twilio.Numbers.Path.V1.Porting.PortInStep { .init(contract: contract, portInRequestSid: portInRequestSid) }
}

extension Twilio.Numbers.Path.V1.Porting.PortInStep {
    public func get() async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1PortingPortIn { try await self.contract.v1.porting.portIn.get(portInRequestSid: self.portInRequestSid) }

    public func delete() async throws(Twilio.Numbers.Failure) { try await self.contract.v1.porting.portIn.delete(portInRequestSid: self.portInRequestSid) }
}
