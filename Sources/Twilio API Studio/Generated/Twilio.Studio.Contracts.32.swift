public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V1.Flow {
    public struct Execution: Sendable {
        package let contract: TwilioStudioContracts.API
        package let flowSid: String
        package let executionSid: String
    }
}

extension Twilio.Studio.Path.V1.Flow {
    public func execution(_ executionSid: String) -> Twilio.Studio.Path.V1.Flow.Execution { .init(contract: contract, flowSid: flowSid, executionSid: executionSid) }
}

extension Twilio.Studio.Path.V1.Flow.Execution {
    public func get() async throws(Twilio.Studio.Failure) -> Twilio.Studio.V1FlowExecution { try await self.contract.v1.flows.executions.get(flowSid: self.flowSid, executionSid: self.executionSid) }

    public func update(status: TwilioStudioContracts.API.V1.Flows.Executions.Request.Update.Status) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V1FlowExecution {
        try await self.contract.v1.flows.executions.update(flowSid: self.flowSid, executionSid: self.executionSid, TwilioStudioContracts.API.V1.Flows.Executions.Request.Update(status: status))
    }

    public func delete() async throws(Twilio.Studio.Failure) { try await self.contract.v1.flows.executions.delete(flowSid: self.flowSid, executionSid: self.executionSid) }
}
