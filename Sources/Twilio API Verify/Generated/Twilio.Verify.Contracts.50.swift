public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service.RateLimit {
    public struct Buckets: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
        package let rateLimitSid: String
    }
}

extension Twilio.Verify.Path.V2.Service.RateLimit {
    public var buckets: Twilio.Verify.Path.V2.Service.RateLimit.Buckets { .init(contract: contract, serviceSid: serviceSid, rateLimitSid: rateLimitSid) }
}

extension Twilio.Verify.Path.V2.Service.RateLimit.Buckets {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Reply.List {
        try await self.contract.v2.services.rateLimits.buckets.list(
            serviceSid: self.serviceSid,
            rateLimitSid: self.rateLimitSid,
            TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(max: Int64, interval: Int64) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceRateLimitBucket {
        try await self.contract.v2.services.rateLimits.buckets.create(
            serviceSid: self.serviceSid,
            rateLimitSid: self.rateLimitSid,
            TwilioVerifyContracts.API.V2.Services.RateLimits.Buckets.Request.Create(max: max, interval: interval)
        )
    }
}
