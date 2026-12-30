public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace.TaskQueue {
    public struct RealTimeStatistics: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
        package let taskQueueSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace.TaskQueue {
    public var realTimeStatistics: Twilio.Taskrouter.Path.V1.Workspace.TaskQueue.RealTimeStatistics { .init(contract: contract, workspaceSid: workspaceSid, taskQueueSid: taskQueueSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.TaskQueue.RealTimeStatistics {
    public func get(taskChannel: String? = nil) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceTaskQueueRealTimeStatistics {
        try await self.contract.v1.workspaces.taskQueues.realTimeStatistics.get(
            workspaceSid: self.workspaceSid,
            taskQueueSid: self.taskQueueSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.RealTimeStatistics.Request.GetQuery(taskChannel: taskChannel)
        ).body
    }

    public func getReply(
        taskChannel: String? = nil
    ) async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.RealTimeStatistics.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceTaskQueueRealTimeStatistics>
    {
        try await self.contract.v1.workspaces.taskQueues.realTimeStatistics.get(
            workspaceSid: self.workspaceSid,
            taskQueueSid: self.taskQueueSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.RealTimeStatistics.Request.GetQuery(taskChannel: taskChannel)
        )
    }
}
