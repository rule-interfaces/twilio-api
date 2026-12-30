public import Twilio_API_Lookups_Types

extension Twilio.Lookups.Path.V2.RateLimits.Field {
    public struct Bucket: Sendable {
        package let contract: TwilioLookupsContracts.API
        package let field: String
    }
}

extension Twilio.Lookups.Path.V2.RateLimits.Field {
    public var bucket: Twilio.Lookups.Path.V2.RateLimits.Field.Bucket { .init(contract: contract, field: field) }
}
