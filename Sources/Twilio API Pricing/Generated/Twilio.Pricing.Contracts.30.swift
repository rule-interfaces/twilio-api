public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path {
    public struct V2: Sendable {
        package let contract: TwilioPricingContracts.API
    }
}

extension Twilio.Pricing.Path {
    public var v2: Twilio.Pricing.Path.V2 { .init(contract: contract) }
}
