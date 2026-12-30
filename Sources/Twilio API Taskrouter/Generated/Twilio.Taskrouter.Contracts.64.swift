public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace.Workflow {
    public struct Statistics: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
        package let workflowSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Workflow {
    public var statistics: Twilio.Taskrouter.Path.V1.Workspace.Workflow.Statistics { .init(contract: contract, workspaceSid: workspaceSid, workflowSid: workflowSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Workflow.Statistics {
    public func get(
        minutes: Int64? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        taskChannel: String? = nil,
        splitByWaitTime: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceWorkflowStatistics {
        try await self.contract.v1.workspaces.workflows.statistics.get(
            workspaceSid: self.workspaceSid,
            workflowSid: self.workflowSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Statistics.Request.GetQuery(
                minutes: minutes,
                startDate: startDate,
                endDate: endDate,
                taskChannel: taskChannel,
                splitByWaitTime: splitByWaitTime
            )
        ).body
    }

    public func getReply(
        minutes: Int64? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        taskChannel: String? = nil,
        splitByWaitTime: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Statistics.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceWorkflowStatistics> {
        try await self.contract.v1.workspaces.workflows.statistics.get(
            workspaceSid: self.workspaceSid,
            workflowSid: self.workflowSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Statistics.Request.GetQuery(
                minutes: minutes,
                startDate: startDate,
                endDate: endDate,
                taskChannel: taskChannel,
                splitByWaitTime: splitByWaitTime
            )
        )
    }
}
