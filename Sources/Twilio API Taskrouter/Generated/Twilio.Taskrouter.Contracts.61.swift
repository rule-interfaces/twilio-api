public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace {
    public struct Workflow: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
        package let workflowSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace {
    public func workflow(_ workflowSid: String) -> Twilio.Taskrouter.Path.V1.Workspace.Workflow { .init(contract: contract, workspaceSid: workspaceSid, workflowSid: workflowSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Workflow {
    public func get() async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceWorkflow {
        try await self.contract.v1.workspaces.workflows.get(workspaceSid: self.workspaceSid, workflowSid: self.workflowSid).body
    }

    public func update(
        friendlyName: String? = nil,
        assignmentCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        fallbackAssignmentCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        configuration: String? = nil,
        taskReservationTimeout: Int64? = nil,
        reEvaluateTasks: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceWorkflow {
        try await self.contract.v1.workspaces.workflows.update(
            workspaceSid: self.workspaceSid,
            workflowSid: self.workflowSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Request.Update(
                friendlyName: friendlyName,
                assignmentCallbackUrl: assignmentCallbackUrl,
                fallbackAssignmentCallbackUrl: fallbackAssignmentCallbackUrl,
                configuration: configuration,
                taskReservationTimeout: taskReservationTimeout,
                reEvaluateTasks: reEvaluateTasks
            )
        ).body
    }

    public func delete() async throws(Twilio.Taskrouter.Failure) { _ = try await self.contract.v1.workspaces.workflows.delete(workspaceSid: self.workspaceSid, workflowSid: self.workflowSid) }

    public func getReply() async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceWorkflow> {
        try await self.contract.v1.workspaces.workflows.get(workspaceSid: self.workspaceSid, workflowSid: self.workflowSid)
    }

    public func updateReply(
        friendlyName: String? = nil,
        assignmentCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        fallbackAssignmentCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        configuration: String? = nil,
        taskReservationTimeout: Int64? = nil,
        reEvaluateTasks: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Reply.UpdateHeaders, Twilio.Taskrouter.WorkspaceWorkflow> {
        try await self.contract.v1.workspaces.workflows.update(
            workspaceSid: self.workspaceSid,
            workflowSid: self.workflowSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Request.Update(
                friendlyName: friendlyName,
                assignmentCallbackUrl: assignmentCallbackUrl,
                fallbackAssignmentCallbackUrl: fallbackAssignmentCallbackUrl,
                configuration: configuration,
                taskReservationTimeout: taskReservationTimeout,
                reEvaluateTasks: reEvaluateTasks
            )
        )
    }

    public func deleteReply() async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workflows.Reply.DeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.v1.workspaces.workflows.delete(workspaceSid: self.workspaceSid, workflowSid: self.workflowSid)
    }
}
