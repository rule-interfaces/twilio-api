public import Twilio_API_Lookups_Types

extension Twilio.Lookups.Path {
    public struct V1: Sendable {
        package let contract: TwilioLookupsContracts.API
    }
}

extension Twilio.Lookups.Path {
    public var v1: Twilio.Lookups.Path.V1 { .init(contract: contract) }
}
