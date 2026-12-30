public import Twilio_API_Lookups_Types

extension Twilio.Lookups.Path {
    public struct V2: Sendable {
        package let contract: TwilioLookupsContracts.API
    }
}

extension Twilio.Lookups.Path {
    public var v2: Twilio.Lookups.Path.V2 { .init(contract: contract) }
}
