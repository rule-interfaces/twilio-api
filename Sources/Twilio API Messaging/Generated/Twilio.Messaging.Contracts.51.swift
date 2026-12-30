public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.A2p.BrandRegistration {
    public struct Vetting: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let brandRegistrationSid: String
        package let brandVettingSid: String
    }
}

extension Twilio.Messaging.Path.V1.A2p.BrandRegistration {
    public func vetting(_ brandVettingSid: String) -> Twilio.Messaging.Path.V1.A2p.BrandRegistration.Vetting {
        .init(contract: contract, brandRegistrationSid: brandRegistrationSid, brandVettingSid: brandVettingSid)
    }
}

extension Twilio.Messaging.Path.V1.A2p.BrandRegistration.Vetting {
    public func get() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1BrandRegistrationsBrandVetting {
        try await self.contract.v1.a2p.brandRegistrations.vettings.get(brandRegistrationSid: self.brandRegistrationSid, brandVettingSid: self.brandVettingSid)
    }
}
