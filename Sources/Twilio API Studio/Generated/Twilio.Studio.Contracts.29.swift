public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V1.Flow.Engagement {
    public struct Steps: Sendable {
        package let contract: TwilioStudioContracts.API
        package let flowSid: String
        package let engagementSid: String
    }
}

extension Twilio.Studio.Path.V1.Flow.Engagement {
    public var steps: Twilio.Studio.Path.V1.Flow.Engagement.Steps { .init(contract: contract, flowSid: flowSid, engagementSid: engagementSid) }
}

extension Twilio.Studio.Path.V1.Flow.Engagement.Steps {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Studio.Failure) -> TwilioStudioContracts.API.V1.Flows.Engagements.Steps.Reply.List {
        try await self.contract.v1.flows.engagements.steps.list(
            flowSid: self.flowSid,
            engagementSid: self.engagementSid,
            TwilioStudioContracts.API.V1.Flows.Engagements.Steps.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
