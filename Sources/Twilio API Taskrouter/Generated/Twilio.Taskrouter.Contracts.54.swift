public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace.TaskQueue {
    public struct Statistics: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
        package let taskQueueSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace.TaskQueue {
    public var statistics: Twilio.Taskrouter.Path.V1.Workspace.TaskQueue.Statistics { .init(contract: contract, workspaceSid: workspaceSid, taskQueueSid: taskQueueSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.TaskQueue.Statistics {
    public func get(
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minutes: Int64? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        taskChannel: String? = nil,
        splitByWaitTime: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceTaskQueueStatistics {
        try await self.contract.v1.workspaces.taskQueues.statistics.get(
            workspaceSid: self.workspaceSid,
            taskQueueSid: self.taskQueueSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Statistics.Request.GetQuery(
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
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Statistics.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceTaskQueueStatistics>
    {
        try await self.contract.v1.workspaces.taskQueues.statistics.get(
            workspaceSid: self.workspaceSid,
            taskQueueSid: self.taskQueueSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Statistics.Request.GetQuery(
                endDate: endDate,
                minutes: minutes,
                startDate: startDate,
                taskChannel: taskChannel,
                splitByWaitTime: splitByWaitTime
            )
        )
    }
}
