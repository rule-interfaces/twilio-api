public import Twilio_API_Lookups_Types

extension Twilio.Lookups.Path.V2.RateLimits {
    public struct Field: Sendable {
        package let contract: TwilioLookupsContracts.API
        package let field: String
    }
}

extension Twilio.Lookups.Path.V2.RateLimits {
    public func field(_ field: String) -> Twilio.Lookups.Path.V2.RateLimits.Field { .init(contract: contract, field: field) }
}
