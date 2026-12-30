public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V3 {
    public struct ControlPlane: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path.V3 {
    public var controlPlane: Twilio.Insights.Path.V3.ControlPlane { .init(contract: contract) }
}
