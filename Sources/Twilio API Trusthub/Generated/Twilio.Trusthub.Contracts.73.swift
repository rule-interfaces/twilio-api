public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.TrustProduct {
    public struct ProvisionalCopy: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let trustProductSid: String
    }
}

extension Twilio.Trusthub.Path.V1.TrustProduct {
    public var provisionalCopy: Twilio.Trusthub.Path.V1.TrustProduct.ProvisionalCopy { .init(contract: contract, trustProductSid: trustProductSid) }
}

extension Twilio.Trusthub.Path.V1.TrustProduct.ProvisionalCopy {
    public func get() async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.TrustProductProvisionalCopy {
        try await self.contract.v1.trustProducts.provisionalCopy.get(trustProductSid: self.trustProductSid)
    }

    public func create() async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.TrustProductProvisionalCopy {
        try await self.contract.v1.trustProducts.provisionalCopy.create(trustProductSid: self.trustProductSid)
    }
}
