public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path {
    public struct V2: Sendable {
        package let contract: TwilioIntelligenceContracts.API
    }
}

extension Twilio.Intelligence.Path {
    public var v2: Twilio.Intelligence.Path.V2 { .init(contract: contract) }
}
