public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1 {
    public struct Policy: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let sid: String
    }
}

extension Twilio.Trusthub.Path.V1 {
    public func policy(_ sid: String) -> Twilio.Trusthub.Path.V1.Policy { .init(contract: contract, sid: sid) }
}

extension Twilio.Trusthub.Path.V1.Policy {
    public func get() async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.Policies { try await self.contract.v1.policies.get(sid: self.sid) }
}
