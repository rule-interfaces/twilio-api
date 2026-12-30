public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace.Workflow {
    public struct CumulativeStatistics: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
        package let workflowSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Workflow {
    public var cumulativeStatistics: Twilio.Taskrouter.Path.V1.Workspace.Workflow.CumulativeStatistics { .init(contract: contract, workspaceSid: workspaceSid, workflowSid: workflowSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Workflow.CumulativeStatistics {
    public func get(
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minutes: Int64? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        taskChannel: String? = nil,
        splitByWaitTime: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceWorkflowCumulativeStatistics {
        try await self.contract.v1.workspaces.workflows.cumulativeStatistics.get(
            workspaceSid: self.workspaceSid,
            workflowSid: self.workflowSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.CumulativeStatistics.Request.GetQuery(
                endDate: endDate,
                minutes: minutes,
                startDate: startDate,
                taskChannel: taskChannel,
                splitByWaitTime: splitByWaitTime
            )
        ).body
    }

    public func getReply(
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minutes: Int64? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        taskChannel: String? = nil,
        splitByWaitTime: String? = nil
    ) async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.CumulativeStatistics.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceWorkflowCumulativeStatistics>
    {
        try await self.contract.v1.workspaces.workflows.cumulativeStatistics.get(
            workspaceSid: self.workspaceSid,
            workflowSid: self.workflowSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.CumulativeStatistics.Request.GetQuery(
                endDate: endDate,
                minutes: minutes,
                startDate: startDate,
                taskChannel: taskChannel,
                splitByWaitTime: splitByWaitTime
            )
        )
    }
}
