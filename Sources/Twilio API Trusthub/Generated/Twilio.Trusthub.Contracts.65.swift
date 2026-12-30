public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1 {
    public struct EndUserType: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let sid: String
    }
}

extension Twilio.Trusthub.Path.V1 {
    public func endUserType(_ sid: String) -> Twilio.Trusthub.Path.V1.EndUserType { .init(contract: contract, sid: sid) }
}

extension Twilio.Trusthub.Path.V1.EndUserType {
    public func get() async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.EndUserType { try await self.contract.v1.endUserTypes.get(sid: self.sid) }
}
