public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path {
    public struct V3: Sendable {
        package let contract: TwilioIntelligenceContracts.API
    }
}

extension Twilio.Intelligence.Path {
    public var v3: Twilio.Intelligence.Path.V3 { .init(contract: contract) }
}
