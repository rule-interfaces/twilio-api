public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path.V2 {
    public struct Trunking: Sendable {
        package let contract: TwilioPricingContracts.API
    }
}

extension Twilio.Pricing.Path.V2 {
    public var trunking: Twilio.Pricing.Path.V2.Trunking { .init(contract: contract) }
}
