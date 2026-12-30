public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V1.VoiceStep {
    public struct Events: Sendable {
        package let contract: TwilioInsightsContracts.API
        package let callSid: String
    }
}

extension Twilio.Insights.Path.V1.VoiceStep {
    public var events: Twilio.Insights.Path.V1.VoiceStep.Events { .init(contract: contract, callSid: callSid) }
}

extension Twilio.Insights.Path.V1.VoiceStep.Events {
    public func list(
        edge: TwilioInsightsContracts.API.V1.Voice.Events.Request.ListQuery.Edge? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Insights.Failure) -> TwilioInsightsContracts.API.V1.Voice.Events.Reply.List {
        try await self.contract.v1.voice.events.list(
            callSid: self.callSid,
            TwilioInsightsContracts.API.V1.Voice.Events.Request.ListQuery(edge: edge, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
