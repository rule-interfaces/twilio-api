public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V1.Flow.Engagement {
    public struct Step: Sendable {
        package let contract: TwilioStudioContracts.API
        package let flowSid: String
        package let engagementSid: String
        package let stepSid: String
    }
}

extension Twilio.Studio.Path.V1.Flow.Engagement {
    public func step(_ stepSid: String) -> Twilio.Studio.Path.V1.Flow.Engagement.Step { .init(contract: contract, flowSid: flowSid, engagementSid: engagementSid, stepSid: stepSid) }
}

extension Twilio.Studio.Path.V1.Flow.Engagement.Step {
    public func get() async throws(Twilio.Studio.Failure) -> Twilio.Studio.V1FlowEngagementStep {
        try await self.contract.v1.flows.engagements.steps.get(flowSid: self.flowSid, engagementSid: self.engagementSid, stepSid: self.stepSid)
    }
}
