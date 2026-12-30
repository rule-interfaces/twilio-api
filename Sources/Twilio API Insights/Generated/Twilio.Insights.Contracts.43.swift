public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V1 {
    public struct VoiceStep: Sendable {
        package let contract: TwilioInsightsContracts.API
        package let callSid: String
    }
}

extension Twilio.Insights.Path.V1 {
    public func voice(_ callSid: String) -> Twilio.Insights.Path.V1.VoiceStep { .init(contract: contract, callSid: callSid) }
}

extension Twilio.Insights.Path.V1.VoiceStep {
    public func get() async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1Call { try await self.contract.v1.voice.get(callSid: self.callSid) }
}
