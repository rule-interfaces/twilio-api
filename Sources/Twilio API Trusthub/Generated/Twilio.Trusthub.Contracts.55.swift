public import Twilio_API_Trusthub_Types

extension Twilio.Trusthub.Path.V1 {
    public struct A2pCampaignRegistration: Sendable {
        package let contract: TwilioTrusthubContracts.API
        package let id: String
    }
}

extension Twilio.Trusthub.Path.V1 {
    public func a2pCampaignRegistration(_ id: String) -> Twilio.Trusthub.Path.V1.A2pCampaignRegistration { .init(contract: contract, id: id) }
}

extension Twilio.Trusthub.Path.V1.A2pCampaignRegistration {
    public func createEmbeddedSession() async throws(Twilio.Trusthub.Failure) -> Twilio.Trusthub.A2pEmbeddedSession {
        try await self.contract.v1.a2PCampaignRegistrations.createEmbeddedSession(id: self.id)
    }
}
