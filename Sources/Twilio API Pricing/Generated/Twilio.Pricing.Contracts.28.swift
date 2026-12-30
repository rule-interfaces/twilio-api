public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path.V1.Voice {
    public struct Country: Sendable {
        package let contract: TwilioPricingContracts.API
        package let isoCountry: String
    }
}

extension Twilio.Pricing.Path.V1.Voice {
    public func country(_ isoCountry: String) -> Twilio.Pricing.Path.V1.Voice.Country { .init(contract: contract, isoCountry: isoCountry) }
}

extension Twilio.Pricing.Path.V1.Voice.Country {
    public func get() async throws(Twilio.Pricing.Failure) -> Twilio.Pricing.V1VoiceCountryInstance { try await self.contract.v1.voice.countries.get(isoCountry: self.isoCountry) }
}
