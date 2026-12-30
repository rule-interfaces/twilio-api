public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path.V2.Voice {
    public struct Country: Sendable {
        package let contract: TwilioPricingContracts.API
        package let isoCountry: String
    }
}

extension Twilio.Pricing.Path.V2.Voice {
    public func country(_ isoCountry: String) -> Twilio.Pricing.Path.V2.Voice.Country { .init(contract: contract, isoCountry: isoCountry) }
}

extension Twilio.Pricing.Path.V2.Voice.Country {
    public func get() async throws(Twilio.Pricing.Failure) -> Twilio.Pricing.V2VoiceCountryInstance { try await self.contract.v2.voice.countries.get(isoCountry: self.isoCountry) }
}
