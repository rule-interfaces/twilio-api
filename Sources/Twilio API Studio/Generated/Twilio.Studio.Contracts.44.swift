public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V2.Flow {
    public struct Execution: Sendable {
        package let contract: TwilioStudioContracts.API
        package let flowSid: String
        package let executionSid: String
    }
}

extension Twilio.Studio.Path.V2.Flow {
    public func execution(_ executionSid: String) -> Twilio.Studio.Path.V2.Flow.Execution { .init(contract: contract, flowSid: flowSid, executionSid: executionSid) }
}

extension Twilio.Studio.Path.V2.Flow.Execution {
    public func get() async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2FlowExecution { try await self.contract.v2.flows.executions.get(flowSid: self.flowSid, executionSid: self.executionSid) }

    public func update(status: TwilioStudioContracts.API.V2.Flows.Executions.Request.Update.Status) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2FlowExecution {
        try await self.contract.v2.flows.executions.update(flowSid: self.flowSid, executionSid: self.executionSid, TwilioStudioContracts.API.V2.Flows.Executions.Request.Update(status: status))
    }

    public func delete() async throws(Twilio.Studio.Failure) { try await self.contract.v2.flows.executions.delete(flowSid: self.flowSid, executionSid: self.executionSid) }
}
