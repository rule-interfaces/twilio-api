public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V1.Flow.Execution {
    public struct Step: Sendable {
        package let contract: TwilioStudioContracts.API
        package let flowSid: String
        package let executionSid: String
        package let stepSid: String
    }
}

extension Twilio.Studio.Path.V1.Flow.Execution {
    public func step(_ stepSid: String) -> Twilio.Studio.Path.V1.Flow.Execution.Step { .init(contract: contract, flowSid: flowSid, executionSid: executionSid, stepSid: stepSid) }
}

extension Twilio.Studio.Path.V1.Flow.Execution.Step {
    public func get() async throws(Twilio.Studio.Failure) -> Twilio.Studio.V1FlowExecutionStep {
        try await self.contract.v1.flows.executions.steps.get(flowSid: self.flowSid, executionSid: self.executionSid, stepSid: self.stepSid)
    }
}
