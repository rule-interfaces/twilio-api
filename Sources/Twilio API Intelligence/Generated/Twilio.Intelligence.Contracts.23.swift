public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence {
    public struct Path: Sendable {
        package let contract: TwilioIntelligenceContracts.API

        public init(_ api: TwilioIntelligenceContracts.API) { contract = api }
    }
}
