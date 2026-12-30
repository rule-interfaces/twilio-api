public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V1.Flow.Execution {
    public struct Context: Sendable {
        package let contract: TwilioStudioContracts.API
        package let flowSid: String
        package let executionSid: String
    }
}

extension Twilio.Studio.Path.V1.Flow.Execution {
    public var context: Twilio.Studio.Path.V1.Flow.Execution.Context { .init(contract: contract, flowSid: flowSid, executionSid: executionSid) }
}

extension Twilio.Studio.Path.V1.Flow.Execution.Context {
    public func get() async throws(Twilio.Studio.Failure) -> Twilio.Studio.V1FlowExecutionContext {
        try await self.contract.v1.flows.executions.context.get(flowSid: self.flowSid, executionSid: self.executionSid)
    }
}
