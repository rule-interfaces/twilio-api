public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path.V1.Messaging {
    public struct Country: Sendable {
        package let contract: TwilioPricingContracts.API
        package let isoCountry: String
    }
}

extension Twilio.Pricing.Path.V1.Messaging {
    public func country(_ isoCountry: String) -> Twilio.Pricing.Path.V1.Messaging.Country { .init(contract: contract, isoCountry: isoCountry) }
}

extension Twilio.Pricing.Path.V1.Messaging.Country {
    public func get() async throws(Twilio.Pricing.Failure) -> Twilio.Pricing.V1MessagingCountryInstance { try await self.contract.v1.messaging.countries.get(isoCountry: self.isoCountry) }
}
