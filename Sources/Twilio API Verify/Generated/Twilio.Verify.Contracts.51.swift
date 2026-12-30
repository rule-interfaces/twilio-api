public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service.RateLimit {
    public struct Bucket: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
        package let rateLimitSid: String
        package let sid: String
    }
}

extension Twilio.Verify.Path.V2.Service.RateLimit {
    public func bucket(_ sid: String) -> Twilio.Verify.Path.V2.Service.RateLimit.Bucket { .init(contract: contract, serviceSid: serviceSid, rateLimitSid: rateLimitSid, sid: sid) }
}

extension Twilio.Verify.Path.V2.Service.RateLimit.Bucket {
    public func get() async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceRateLimitBucket {
        try await self.contract.v2.services.rateLimits.buckets.get(serviceSid: self.serviceSid, rateLimitSid: self.rateLimitSid, sid: self.sid)
    }

    public func update(max: Int64? = nil, interval: Int64? = nil) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceRateLimitBucket {
        try await self.contract.v2.services.rateLimits.buckets.update(
            serviceSid: self.serviceSid,
            rateLimitSid: self.rateLimitSid,
            sid: self.sid,
            TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Request.Update(max: max, interval: interval)
        )
    }

    public func delete() async throws(Twilio.Verify.Failure) {
        try await self.contract.v2.services.rateLimits.buckets.delete(serviceSid: self.serviceSid, rateLimitSid: self.rateLimitSid, sid: self.sid)
    }
}
