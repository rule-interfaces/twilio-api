public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1.A2p {
    public struct BrandRegistration: Sendable {
        package let contract: TwilioMessagingContracts.API
        package let brandRegistrationSid: String
    }
}

extension Twilio.Messaging.Path.V1.A2p {
    public func brandRegistration(_ brandRegistrationSid: String) -> Twilio.Messaging.Path.V1.A2p.BrandRegistration { .init(contract: contract, brandRegistrationSid: brandRegistrationSid) }
}

extension Twilio.Messaging.Path.V1.A2p.BrandRegistration {
    public func smsOtp() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1BrandRegistrationsBrandRegistrationOtp {
        try await self.contract.v1.a2p.brandRegistrations.smsOtp(brandRegistrationSid: self.brandRegistrationSid)
    }

    public func get() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1BrandRegistrations {
        try await self.contract.v1.a2p.brandRegistrations.get(brandRegistrationSid: self.brandRegistrationSid)
    }

    public func update() async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1BrandRegistrations {
        try await self.contract.v1.a2p.brandRegistrations.update(brandRegistrationSid: self.brandRegistrationSid)
    }
}
