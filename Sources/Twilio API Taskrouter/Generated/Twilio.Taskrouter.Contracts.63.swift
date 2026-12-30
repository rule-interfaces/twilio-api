public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace.Workflow {
    public struct RealTimeStatistics: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
        package let workflowSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Workflow {
    public var realTimeStatistics: Twilio.Taskrouter.Path.V1.Workspace.Workflow.RealTimeStatistics { .init(contract: contract, workspaceSid: workspaceSid, workflowSid: workflowSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Workflow.RealTimeStatistics {
    public func get(taskChannel: String? = nil) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceWorkflowRealTimeStatistics {
        try await self.contract.v1.workspaces.workflows.realTimeStatistics.get(
            workspaceSid: self.workspaceSid,
            workflowSid: self.workflowSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.RealTimeStatistics.Request.GetQuery(taskChannel: taskChannel)
        ).body
    }

    public func getReply(
        taskChannel: String? = nil
    ) async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.RealTimeStatistics.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceWorkflowRealTimeStatistics>
    {
        try await self.contract.v1.workspaces.workflows.realTimeStatistics.get(
            workspaceSid: self.workspaceSid,
            workflowSid: self.workflowSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.RealTimeStatistics.Request.GetQuery(taskChannel: taskChannel)
        )
    }
}
