public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path.V2.Voice {
    public struct Numbers: Sendable {
        package let contract: TwilioPricingContracts.API
    }
}

extension Twilio.Pricing.Path.V2.Voice {
    public var numbers: Twilio.Pricing.Path.V2.Voice.Numbers { .init(contract: contract) }
}
