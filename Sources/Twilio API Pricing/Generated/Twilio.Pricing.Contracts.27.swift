public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path.V1.Voice {
    public struct Numbers: Sendable {
        package let contract: TwilioPricingContracts.API
    }
}

extension Twilio.Pricing.Path.V1.Voice {
    public var numbers: Twilio.Pricing.Path.V1.Voice.Numbers { .init(contract: contract) }
}
