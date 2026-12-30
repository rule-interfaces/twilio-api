public import Coder
public import IETF_RFC_3986
public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1 {
    public struct TrustProduct: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let trustProductSid: String
    }
}

extension Twilio.Trusthub.Path.V1 {
    public func trustProduct(_ trustProductSid: String) -> Twilio.Trusthub.Path.V1.TrustProduct { .init(contract: contract, trustProductSid: trustProductSid) }
}

extension Twilio.Trusthub.Path.V1.TrustProduct {
    public func get() async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.TrustProduct { try await self.contract.v1.trustProducts.get(trustProductSid: self.trustProductSid) }

    public func update(
        status: TwilioTrusthubContracts.API.V1.TrustProducts.Request.Update.Status? = nil,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        friendlyName: String? = nil,
        email: String? = nil
    ) async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.TrustProduct {
        try await self.contract.v1.trustProducts.update(
            trustProductSid: self.trustProductSid,
            TwilioTrusthubContracts.API.V1.TrustProducts.Request.Update(status: status, statusCallback: statusCallback, friendlyName: friendlyName, email: email)
        )
    }

    public func delete() async throws(Twilio.Trusthub.Failure) { try await self.contract.v1.trustProducts.delete(trustProductSid: self.trustProductSid) }
}
