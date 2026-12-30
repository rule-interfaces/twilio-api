public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace {
    public struct TaskQueue: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
        package let taskQueueSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace {
    public func taskQueue(_ taskQueueSid: String) -> Twilio.Taskrouter.Path.V1.Workspace.TaskQueue { .init(contract: contract, workspaceSid: workspaceSid, taskQueueSid: taskQueueSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.TaskQueue {
    public func get() async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceTaskQueue {
        try await self.contract.v1.workspaces.taskQueues.get(workspaceSid: self.workspaceSid, taskQueueSid: self.taskQueueSid).body
    }

    public func update(
        friendlyName: String? = nil,
        targetWorkers: String? = nil,
        reservationActivitySid: String? = nil,
        assignmentActivitySid: String? = nil,
        maxReservedWorkers: Int64? = nil,
        taskOrder: TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Update.TaskOrder? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceTaskQueue {
        try await self.contract.v1.workspaces.taskQueues.update(
            workspaceSid: self.workspaceSid,
            taskQueueSid: self.taskQueueSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Update(
                friendlyName: friendlyName,
                targetWorkers: targetWorkers,
                reservationActivitySid: reservationActivitySid,
                assignmentActivitySid: assignmentActivitySid,
                maxReservedWorkers: maxReservedWorkers,
                taskOrder: taskOrder
            )
        ).body
    }

    public func delete() async throws(Twilio.Taskrouter.Failure) { _ = try await self.contract.v1.workspaces.taskQueues.delete(workspaceSid: self.workspaceSid, taskQueueSid: self.taskQueueSid) }

    public func getReply() async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceTaskQueue>
    {
        try await self.contract.v1.workspaces.taskQueues.get(workspaceSid: self.workspaceSid, taskQueueSid: self.taskQueueSid)
    }

    public func updateReply(
        friendlyName: String? = nil,
        targetWorkers: String? = nil,
        reservationActivitySid: String? = nil,
        assignmentActivitySid: String? = nil,
        maxReservedWorkers: Int64? = nil,
        taskOrder: TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Update.TaskOrder? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.UpdateHeaders, Twilio.Taskrouter.WorkspaceTaskQueue> {
        try await self.contract.v1.workspaces.taskQueues.update(
            workspaceSid: self.workspaceSid,
            taskQueueSid: self.taskQueueSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Update(
                friendlyName: friendlyName,
                targetWorkers: targetWorkers,
                reservationActivitySid: reservationActivitySid,
                assignmentActivitySid: assignmentActivitySid,
                maxReservedWorkers: maxReservedWorkers,
                taskOrder: taskOrder
            )
        )
    }

    public func deleteReply() async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.DeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.v1.workspaces.taskQueues.delete(workspaceSid: self.workspaceSid, taskQueueSid: self.taskQueueSid)
    }
}
