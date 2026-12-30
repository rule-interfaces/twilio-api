public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.TrustProduct {
    public struct Evaluation: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let trustProductSid: String
        package let sid: String
    }
}

extension Twilio.Trusthub.Path.V1.TrustProduct {
    public func evaluation(_ sid: String) -> Twilio.Trusthub.Path.V1.TrustProduct.Evaluation { .init(contract: contract, trustProductSid: trustProductSid, sid: sid) }
}

extension Twilio.Trusthub.Path.V1.TrustProduct.Evaluation {
    public func get() async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.TrustProductEvaluation {
        try await self.contract.v1.trustProducts.evaluations.get(trustProductSid: self.trustProductSid, sid: self.sid)
    }
}
