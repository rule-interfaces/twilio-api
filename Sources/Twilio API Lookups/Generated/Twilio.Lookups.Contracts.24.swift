public import Twilio_API_Lookups_Types

extension Twilio.Lookups.Path.V2.RateLimits {
    public struct Fields: Sendable {
        package let contract: TwilioLookupsContracts.API
    }
}

extension Twilio.Lookups.Path.V2.RateLimits {
    public var fields: Twilio.Lookups.Path.V2.RateLimits.Fields { .init(contract: contract) }
}
