public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V1.VoiceStep {
    public struct Annotation: Sendable {
        package let contract: TwilioInsightsContracts.API
        package let callSid: String
    }
}

extension Twilio.Insights.Path.V1.VoiceStep {
    public var annotation: Twilio.Insights.Path.V1.VoiceStep.Annotation { .init(contract: contract, callSid: callSid) }
}

extension Twilio.Insights.Path.V1.VoiceStep.Annotation {
    public func get() async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1CallAnnotation { try await self.contract.v1.voice.annotation.get(callSid: self.callSid) }

    public func update(
        answeredBy: TwilioInsightsContracts.API.V1.Voice.Annotation.Request.Update.AnsweredBy? = nil,
        connectivityIssue: TwilioInsightsContracts.API.V1.Voice.Annotation.Request.Update.ConnectivityIssue? = nil,
        qualityIssues: String? = nil,
        spam: Bool? = nil,
        callScore: Int64? = nil,
        comment: String? = nil,
        incident: String? = nil
    ) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1CallAnnotation {
        try await self.contract.v1.voice.annotation.update(
            callSid: self.callSid,
            TwilioInsightsContracts.API.V1.Voice.Annotation.Request.Update(
                answeredBy: answeredBy,
                connectivityIssue: connectivityIssue,
                qualityIssues: qualityIssues,
                spam: spam,
                callScore: callScore,
                comment: comment,
                incident: incident
            )
        )
    }
}
