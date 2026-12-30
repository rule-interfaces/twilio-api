public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path.V1.PhoneNumbers {
    public struct Country: Sendable {
        package let contract: TwilioPricingContracts.API
        package let isoCountry: String
    }
}

extension Twilio.Pricing.Path.V1.PhoneNumbers {
    public func country(_ isoCountry: String) -> Twilio.Pricing.Path.V1.PhoneNumbers.Country { .init(contract: contract, isoCountry: isoCountry) }
}

extension Twilio.Pricing.Path.V1.PhoneNumbers.Country {
    public func get() async throws(Twilio.Pricing.Failure) -> Twilio.Pricing.V1PhoneNumberCountryInstance { try await self.contract.v1.phoneNumbers.countries.get(isoCountry: self.isoCountry) }
}
