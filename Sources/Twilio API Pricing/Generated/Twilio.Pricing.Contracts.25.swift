public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path.V1 {
    public struct Voice: Sendable {
        package let contract: TwilioPricingContracts.API
    }
}

extension Twilio.Pricing.Path.V1 {
    public var voice: Twilio.Pricing.Path.V1.Voice { .init(contract: contract) }
}
