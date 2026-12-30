public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.TrustProduct {
    public struct EntityAssignment: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let trustProductSid: String
        package let sid: String
    }
}

extension Twilio.Trusthub.Path.V1.TrustProduct {
    public func entityAssignment(_ sid: String) -> Twilio.Trusthub.Path.V1.TrustProduct.EntityAssignment { .init(contract: contract, trustProductSid: trustProductSid, sid: sid) }
}

extension Twilio.Trusthub.Path.V1.TrustProduct.EntityAssignment {
    public func get() async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.TrustProductEntityAssignment {
        try await self.contract.v1.trustProducts.entityAssignments.get(trustProductSid: self.trustProductSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Trusthub.Failure) { try await self.contract.v1.trustProducts.entityAssignments.delete(trustProductSid: self.trustProductSid, sid: self.sid) }
}
