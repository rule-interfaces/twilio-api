public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1.TrustProduct {
    public struct ChannelEndpointAssignment: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let trustProductSid: String
        package let sid: String
    }
}

extension Twilio.Trusthub.Path.V1.TrustProduct {
    public func channelEndpointAssignment(_ sid: String) -> Twilio.Trusthub.Path.V1.TrustProduct.ChannelEndpointAssignment { .init(contract: contract, trustProductSid: trustProductSid, sid: sid) }
}

extension Twilio.Trusthub.Path.V1.TrustProduct.ChannelEndpointAssignment {
    public func get() async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.TrustProductChannelEndpointAssignment {
        try await self.contract.v1.trustProducts.channelEndpointAssignments.get(trustProductSid: self.trustProductSid, sid: self.sid)
    }

    public func delete() async throws(Twilio.Trusthub.Failure) { try await self.contract.v1.trustProducts.channelEndpointAssignments.delete(trustProductSid: self.trustProductSid, sid: self.sid) }
}
