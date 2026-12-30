public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1 {
    public struct ESimProfile: Sendable {
        package let contract: TwilioSupersimContracts.API
        package let sid: String
    }
}

extension Twilio.Supersim.Path.V1 {
    public func eSimProfile(_ sid: String) -> Twilio.Supersim.Path.V1.ESimProfile { .init(contract: contract, sid: sid) }
}

extension Twilio.Supersim.Path.V1.ESimProfile {
    public func get() async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.EsimProfile { try await self.contract.v1.eSimProfiles.get(sid: self.sid) }
}
