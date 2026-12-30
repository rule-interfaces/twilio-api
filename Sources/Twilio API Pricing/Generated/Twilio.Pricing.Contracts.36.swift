public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path.V2 {
    public struct Voice: Sendable {
        package let contract: TwilioPricingContracts.API
    }
}

extension Twilio.Pricing.Path.V2 {
    public var voice: Twilio.Pricing.Path.V2.Voice { .init(contract: contract) }
}
