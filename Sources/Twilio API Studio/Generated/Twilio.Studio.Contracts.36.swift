public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V1.Flow.Execution.Step {
    public struct Context: Sendable {
        package let contract: TwilioStudioContracts.API
        package let flowSid: String
        package let executionSid: String
        package let stepSid: String
    }
}

extension Twilio.Studio.Path.V1.Flow.Execution.Step {
    public var context: Twilio.Studio.Path.V1.Flow.Execution.Step.Context { .init(contract: contract, flowSid: flowSid, executionSid: executionSid, stepSid: stepSid) }
}

extension Twilio.Studio.Path.V1.Flow.Execution.Step.Context {
    public func get() async throws(Twilio.Studio.Failure) -> Twilio.Studio.V1FlowExecutionStepContext {
        try await self.contract.v1.flows.executions.steps.context.get(flowSid: self.flowSid, executionSid: self.executionSid, stepSid: self.stepSid)
    }
}
