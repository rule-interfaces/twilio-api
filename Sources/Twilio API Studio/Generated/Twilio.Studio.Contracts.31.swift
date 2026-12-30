public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V1.Flow.Engagement.Step {
    public struct Context: Sendable {
        package let contract: TwilioStudioContracts.API
        package let flowSid: String
        package let engagementSid: String
        package let stepSid: String
    }
}

extension Twilio.Studio.Path.V1.Flow.Engagement.Step {
    public var context: Twilio.Studio.Path.V1.Flow.Engagement.Step.Context { .init(contract: contract, flowSid: flowSid, engagementSid: engagementSid, stepSid: stepSid) }
}

extension Twilio.Studio.Path.V1.Flow.Engagement.Step.Context {
    public func get() async throws(Twilio.Studio.Failure) -> Twilio.Studio.V1FlowEngagementStepContext {
        try await self.contract.v1.flows.engagements.steps.context.get(flowSid: self.flowSid, engagementSid: self.engagementSid, stepSid: self.stepSid)
    }
}
