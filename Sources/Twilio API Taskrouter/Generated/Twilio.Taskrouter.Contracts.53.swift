public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace.TaskQueue {
    public struct CumulativeStatistics: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
        package let taskQueueSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace.TaskQueue {
    public var cumulativeStatistics: Twilio.Taskrouter.Path.V1.Workspace.TaskQueue.CumulativeStatistics { .init(contract: contract, workspaceSid: workspaceSid, taskQueueSid: taskQueueSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.TaskQueue.CumulativeStatistics {
    public func get(
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minutes: Int64? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        taskChannel: String? = nil,
        splitByWaitTime: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceTaskQueueCumulativeStatistics {
        try await self.contract.v1.workspaces.taskQueues.cumulativeStatistics.get(
            workspaceSid: self.workspaceSid,
            taskQueueSid: self.taskQueueSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics.Request.GetQuery(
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
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceTaskQueueCumulativeStatistics>
    {
        try await self.contract.v1.workspaces.taskQueues.cumulativeStatistics.get(
            workspaceSid: self.workspaceSid,
            taskQueueSid: self.taskQueueSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.CumulativeStatistics.Request.GetQuery(
                endDate: endDate,
                minutes: minutes,
                startDate: startDate,
                taskChannel: taskChannel,
                splitByWaitTime: splitByWaitTime
            )
        )
    }
}
