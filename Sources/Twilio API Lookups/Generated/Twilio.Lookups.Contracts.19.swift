public import Twilio_API_Lookups_Types

extension Twilio.Lookups.Path.V2 {
    public struct PhoneNumbers: Sendable {
        package let contract: TwilioLookupsContracts.API
    }
}

extension Twilio.Lookups.Path.V2 {
    public var phoneNumbers: Twilio.Lookups.Path.V2.PhoneNumbers { .init(contract: contract) }
}
