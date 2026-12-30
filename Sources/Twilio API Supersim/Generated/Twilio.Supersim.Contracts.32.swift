public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1 {
    public struct Network: Sendable {
        package let contract: TwilioSupersimContracts.API
        package let sid: String
    }
}

extension Twilio.Supersim.Path.V1 {
    public func network(_ sid: String) -> Twilio.Supersim.Path.V1.Network { .init(contract: contract, sid: sid) }
}

extension Twilio.Supersim.Path.V1.Network {
    public func get() async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.Network { try await self.contract.v1.networks.get(sid: self.sid) }
}
