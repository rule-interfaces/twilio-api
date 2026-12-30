public import Twilio_API_Lookups_Types

extension Twilio.Lookups.Path.V1 {
    public struct PhoneNumbers: Sendable {
        package let contract: TwilioLookupsContracts.API
    }
}

extension Twilio.Lookups.Path.V1 {
    public var phoneNumbers: Twilio.Lookups.Path.V1.PhoneNumbers { .init(contract: contract) }
}
