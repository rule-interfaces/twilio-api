public import Twilio_API_Lookups_Types

extension Twilio.Lookups.Path.V2.RateLimits.Field {
    public struct BucketStep: Sendable {
        package let contract: TwilioLookupsContracts.API
        package let field: String
        package let bucket: String
    }
}

extension Twilio.Lookups.Path.V2.RateLimits.Field {
    public func bucket(_ bucket: String) -> Twilio.Lookups.Path.V2.RateLimits.Field.BucketStep { .init(contract: contract, field: field, bucket: bucket) }
}

extension Twilio.Lookups.Path.V2.RateLimits.Field.BucketStep {
    public func get() async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.RateLimitResponse { try await self.contract.v2.rateLimits.fields.bucket.get(field: self.field, bucket: self.bucket) }

    public func update(limit: Int32? = nil, ttl: Int32? = nil) async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.RateLimitResponse {
        try await self.contract.v2.rateLimits.fields.bucket.update(
            field: self.field,
            bucket: self.bucket,
            TwilioLookupsContracts.API.V2.RateLimits.Fields.Bucket.Request.Update(limit: limit, ttl: ttl)
        )
    }

    public func delete() async throws(Twilio.Lookups.Failure) { try await self.contract.v2.rateLimits.fields.bucket.delete(field: self.field, bucket: self.bucket) }
}
