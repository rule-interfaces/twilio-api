public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V1.VoiceStep {
    public struct Summary: Sendable {
        package let contract: TwilioInsightsContracts.API
        package let callSid: String
    }
}

extension Twilio.Insights.Path.V1.VoiceStep {
    public var summary: Twilio.Insights.Path.V1.VoiceStep.Summary { .init(contract: contract, callSid: callSid) }
}

extension Twilio.Insights.Path.V1.VoiceStep.Summary {
    public func get(processingState: TwilioInsightsContracts.API.V1.Voice.Summary.Request.GetQuery.ProcessingState? = nil) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1CallSummary {
        try await self.contract.v1.voice.summary.get(callSid: self.callSid, TwilioInsightsContracts.API.V1.Voice.Summary.Request.GetQuery(processingState: processingState))
    }
}
