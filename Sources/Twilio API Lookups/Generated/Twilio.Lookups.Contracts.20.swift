public import Twilio_API_Lookups_Types

extension Twilio.Lookups.Path.V2 {
    public struct Batch: Sendable {
        package let contract: TwilioLookupsContracts.API
    }
}

extension Twilio.Lookups.Path.V2 {
    public var batch: Twilio.Lookups.Path.V2.Batch { .init(contract: contract) }
}
