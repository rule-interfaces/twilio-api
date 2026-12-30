public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace {
    public struct TaskQueues: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace {
    public var taskQueues: Twilio.Taskrouter.Path.V1.Workspace.TaskQueues { .init(contract: contract, workspaceSid: workspaceSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.TaskQueues {
    public func list(
        friendlyName: String? = nil,
        evaluateWorkerAttributes: String? = nil,
        workerSid: String? = nil,
        ordering: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.List {
        try await self.contract.v1.workspaces.taskQueues.list(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.ListQuery(
                friendlyName: friendlyName,
                evaluateWorkerAttributes: evaluateWorkerAttributes,
                workerSid: workerSid,
                ordering: ordering,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        ).body
    }

    public func create(
        friendlyName: String,
        targetWorkers: String? = nil,
        maxReservedWorkers: Int64? = nil,
        taskOrder: TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Create.TaskOrder? = nil,
        reservationActivitySid: String? = nil,
        assignmentActivitySid: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceTaskQueue {
        try await self.contract.v1.workspaces.taskQueues.create(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Create(
                friendlyName: friendlyName,
                targetWorkers: targetWorkers,
                maxReservedWorkers: maxReservedWorkers,
                taskOrder: taskOrder,
                reservationActivitySid: reservationActivitySid,
                assignmentActivitySid: assignmentActivitySid
            )
        ).body
    }

    public func listReply(
        friendlyName: String? = nil,
        evaluateWorkerAttributes: String? = nil,
        workerSid: String? = nil,
        ordering: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.ListHeaders, TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.List>
    {
        try await self.contract.v1.workspaces.taskQueues.list(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.ListQuery(
                friendlyName: friendlyName,
                evaluateWorkerAttributes: evaluateWorkerAttributes,
                workerSid: workerSid,
                ordering: ordering,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }

    public func createReply(
        friendlyName: String,
        targetWorkers: String? = nil,
        maxReservedWorkers: Int64? = nil,
        taskOrder: TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Create.TaskOrder? = nil,
        reservationActivitySid: String? = nil,
        assignmentActivitySid: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Reply.CreateHeaders, Twilio.Taskrouter.WorkspaceTaskQueue> {
        try await self.contract.v1.workspaces.taskQueues.create(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Request.Create(
                friendlyName: friendlyName,
                targetWorkers: targetWorkers,
                maxReservedWorkers: maxReservedWorkers,
                taskOrder: taskOrder,
                reservationActivitySid: reservationActivitySid,
                assignmentActivitySid: assignmentActivitySid
            )
        )
    }
}
