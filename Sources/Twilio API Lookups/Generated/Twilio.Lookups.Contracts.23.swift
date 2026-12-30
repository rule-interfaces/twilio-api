public import Twilio_API_Lookups_Types

extension Twilio.Lookups.Path.V2 {
    public struct RateLimits: Sendable {
        package let contract: TwilioLookupsContracts.API
    }
}

extension Twilio.Lookups.Path.V2 {
    public var rateLimits: Twilio.Lookups.Path.V2.RateLimits { .init(contract: contract) }
}

extension Twilio.Lookups.Path.V2.RateLimits {
    public func get(fields: [String]? = nil) async throws(Twilio.Lookups.Failure) -> TwilioLookupsContracts.API.V2.RateLimits.Reply.Get {
        try await self.contract.v2.rateLimits.get(TwilioLookupsContracts.API.V2.RateLimits.Request.GetQuery(fields: fields))
    }
}
