public import Twilio_API_Pricing_Types

extension Twilio.Pricing.Path.V1 {
    public struct PhoneNumbers: Sendable {
        package let contract: TwilioPricingContracts.API
    }
}

extension Twilio.Pricing.Path.V1 {
    public var phoneNumbers: Twilio.Pricing.Path.V1.PhoneNumbers { .init(contract: contract) }
}
