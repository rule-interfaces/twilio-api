public import Twilio_API_Pricing_Types

extension Twilio.Pricing {
    public struct Path: Sendable {
        package let contract: TwilioPricingContracts.API

        public init(_ api: TwilioPricingContracts.API) { contract = api }
    }
}
