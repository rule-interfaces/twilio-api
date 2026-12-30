public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service {
    public struct RateLimit: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
        package let rateLimitSid: String
    }
}

extension Twilio.Verify.Path.V2.Service {
    public func rateLimit(_ rateLimitSid: String) -> Twilio.Verify.Path.V2.Service.RateLimit { .init(contract: contract, serviceSid: serviceSid, rateLimitSid: rateLimitSid) }
}

extension Twilio.Verify.Path.V2.Service.RateLimit {
    public func get() async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceRateLimit {
        try await self.contract.v2.services.rateLimits.get(serviceSid: self.serviceSid, rateLimitSid: self.rateLimitSid)
    }

    public func update(description: String? = nil) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceRateLimit {
        try await self.contract.v2.services.rateLimits.update(
            serviceSid: self.serviceSid,
            rateLimitSid: self.rateLimitSid,
            TwilioVerifyContracts.API.V2.Services.RateLimits.Request.Update(description: description)
        )
    }

    public func delete() async throws(Twilio.Verify.Failure) { try await self.contract.v2.services.rateLimits.delete(serviceSid: self.serviceSid, rateLimitSid: self.rateLimitSid) }
}
