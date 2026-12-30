public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace {
    public struct Task: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
        package let taskSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace {
    public func task(_ taskSid: String) -> Twilio.Taskrouter.Path.V1.Workspace.Task { .init(contract: contract, workspaceSid: workspaceSid, taskSid: taskSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Task {
    public func get() async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceTask {
        try await self.contract.v1.workspaces.tasks.get(workspaceSid: self.workspaceSid, taskSid: self.taskSid).body
    }

    public func update(
        attributes: String? = nil,
        assignmentStatus: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.Update.AssignmentStatus? = nil,
        reason: String? = nil,
        priority: Int64? = nil,
        taskChannel: String? = nil,
        virtualStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceTask {
        try await self.contract.v1.workspaces.tasks.update(
            workspaceSid: self.workspaceSid,
            taskSid: self.taskSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.Update(
                attributes: attributes,
                assignmentStatus: assignmentStatus,
                reason: reason,
                priority: priority,
                taskChannel: taskChannel,
                virtualStartTime: virtualStartTime
            )
        ).body
    }

    public func delete(ifMatch: String? = nil) async throws(Twilio.Taskrouter.Failure) {
        _ = try await self.contract.v1.workspaces.tasks.delete(
            workspaceSid: self.workspaceSid,
            taskSid: self.taskSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.DeleteHeaders(ifMatch: ifMatch)
        )
    }

    public func getReply() async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceTask> {
        try await self.contract.v1.workspaces.tasks.get(workspaceSid: self.workspaceSid, taskSid: self.taskSid)
    }

    public func updateReply(
        attributes: String? = nil,
        assignmentStatus: TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.Update.AssignmentStatus? = nil,
        reason: String? = nil,
        priority: Int64? = nil,
        taskChannel: String? = nil,
        virtualStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.UpdateHeaders, Twilio.Taskrouter.WorkspaceTask> {
        try await self.contract.v1.workspaces.tasks.update(
            workspaceSid: self.workspaceSid,
            taskSid: self.taskSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.Update(
                attributes: attributes,
                assignmentStatus: assignmentStatus,
                reason: reason,
                priority: priority,
                taskChannel: taskChannel,
                virtualStartTime: virtualStartTime
            )
        )
    }

    public func deleteReply(
        ifMatch: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Reply.DeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.v1.workspaces.tasks.delete(
            workspaceSid: self.workspaceSid,
            taskSid: self.taskSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Tasks.Request.DeleteHeaders(ifMatch: ifMatch)
        )
    }
}
