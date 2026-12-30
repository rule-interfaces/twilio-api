public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path.V2.Trunking {
    public struct Numbers: Sendable {
        package let contract: TwilioPricingContracts.API
    }
}

extension Twilio.Pricing.Path.V2.Trunking {
    public var numbers: Twilio.Pricing.Path.V2.Trunking.Numbers { .init(contract: contract) }
}
