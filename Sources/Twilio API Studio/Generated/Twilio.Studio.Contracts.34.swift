public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V1.Flow.Execution {
    public struct Steps: Sendable {
        package let contract: TwilioStudioContracts.API
        package let flowSid: String
        package let executionSid: String
    }
}

extension Twilio.Studio.Path.V1.Flow.Execution {
    public var steps: Twilio.Studio.Path.V1.Flow.Execution.Steps { .init(contract: contract, flowSid: flowSid, executionSid: executionSid) }
}

extension Twilio.Studio.Path.V1.Flow.Execution.Steps {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Studio.Failure) -> TwilioStudioContracts.API.V1.Flows.Executions.Steps.Reply.List {
        try await self.contract.v1.flows.executions.steps.list(
            flowSid: self.flowSid,
            executionSid: self.executionSid,
            TwilioStudioContracts.API.V1.Flows.Executions.Steps.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
