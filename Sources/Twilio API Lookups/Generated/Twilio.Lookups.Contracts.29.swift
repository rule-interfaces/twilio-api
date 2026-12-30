public import Twilio_API_Lookups_Types

extension Twilio.Lookups.Path.V2.PhoneNumber {
    public struct Overrides: Sendable {
        package let contract: TwilioLookupsContracts.API
        package let phoneNumber: String
    }
}

extension Twilio.Lookups.Path.V2.PhoneNumber {
    public var overrides: Twilio.Lookups.Path.V2.PhoneNumber.Overrides { .init(contract: contract, phoneNumber: phoneNumber) }
}
