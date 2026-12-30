public import Coder
public import IETF_RFC_3339
public import Twilio_API_Studio_Types

extension Twilio.Studio.Path.V2.Flow {
    public struct Executions: Sendable {
        package let contract: TwilioStudioContracts.API
        package let flowSid: String
    }
}

extension Twilio.Studio.Path.V2.Flow {
    public var executions: Twilio.Studio.Path.V2.Flow.Executions { .init(contract: contract, flowSid: flowSid) }
}

extension Twilio.Studio.Path.V2.Flow.Executions {
    public func list(
        status: TwilioStudioContracts.API.V2.Flows.Executions.Request.ListQuery.Status? = nil,
        dateCreatedFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateCreatedTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Studio.Failure) -> TwilioStudioContracts.API.V2.Flows.Executions.Reply.List {
        try await self.contract.v2.flows.executions.list(
            flowSid: self.flowSid,
            TwilioStudioContracts.API.V2.Flows.Executions.Request.ListQuery(
                status: status,
                dateCreatedFrom: dateCreatedFrom,
                dateCreatedTo: dateCreatedTo,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }

    public func create(to: String, from: String, parameters: [String: String]? = nil) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2FlowExecution {
        try await self.contract.v2.flows.executions.create(flowSid: self.flowSid, TwilioStudioContracts.API.V2.Flows.Executions.Request.Create(to: to, from: from, parameters: parameters))
    }
}
