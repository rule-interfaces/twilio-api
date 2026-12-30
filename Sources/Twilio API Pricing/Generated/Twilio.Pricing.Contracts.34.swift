public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path.V2.Trunking {
    public struct Country: Sendable {
        package let contract: TwilioPricingContracts.API
        package let isoCountry: String
    }
}

extension Twilio.Pricing.Path.V2.Trunking {
    public func country(_ isoCountry: String) -> Twilio.Pricing.Path.V2.Trunking.Country { .init(contract: contract, isoCountry: isoCountry) }
}

extension Twilio.Pricing.Path.V2.Trunking.Country {
    public func get() async throws(Twilio.Pricing.Failure) -> Twilio.Pricing.V2TrunkingCountryInstance { try await self.contract.v2.trunking.countries.get(isoCountry: self.isoCountry) }
}
