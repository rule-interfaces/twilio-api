public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path {
    public struct V1: Sendable {
        package let contract: TwilioPricingContracts.API
    }
}

extension Twilio.Pricing.Path {
    public var v1: Twilio.Pricing.Path.V1 { .init(contract: contract) }
}
