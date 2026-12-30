public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V3 {
    public struct ControlPlane: Sendable {
        package let contract: TwilioIntelligenceContracts.API
    }
}

extension Twilio.Intelligence.Path.V3 {
    public var controlPlane: Twilio.Intelligence.Path.V3.ControlPlane { .init(contract: contract) }
}
