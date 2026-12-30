public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path.V1 {
    public struct Messaging: Sendable {
        package let contract: TwilioPricingContracts.API
    }
}

extension Twilio.Pricing.Path.V1 {
    public var messaging: Twilio.Pricing.Path.V1.Messaging { .init(contract: contract) }
}
