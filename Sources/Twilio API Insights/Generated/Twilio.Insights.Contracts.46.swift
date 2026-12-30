public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V1.VoiceStep {
    public struct Metrics: Sendable {
        package let contract: TwilioInsightsContracts.API
        package let callSid: String
    }
}

extension Twilio.Insights.Path.V1.VoiceStep {
    public var metrics: Twilio.Insights.Path.V1.VoiceStep.Metrics { .init(contract: contract, callSid: callSid) }
}

extension Twilio.Insights.Path.V1.VoiceStep.Metrics {
    public func list(
        edge: TwilioInsightsContracts.API.V1.Voice.Metrics.Request.ListQuery.Edge? = nil,
        direction: TwilioInsightsContracts.API.V1.Voice.Metrics.Request.ListQuery.Direction? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Insights.Failure) -> TwilioInsightsContracts.API.V1.Voice.Metrics.Reply.List {
        try await self.contract.v1.voice.metrics.list(
            callSid: self.callSid,
            TwilioInsightsContracts.API.V1.Voice.Metrics.Request.ListQuery(edge: edge, direction: direction, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
