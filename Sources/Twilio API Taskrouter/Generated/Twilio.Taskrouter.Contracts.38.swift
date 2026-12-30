public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace.Workers {
    public struct Statistics: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Workers {
    public var statistics: Twilio.Taskrouter.Path.V1.Workspace.Workers.Statistics { .init(contract: contract, workspaceSid: workspaceSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Workers.Statistics {
    public func get(
        minutes: Int64? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        taskQueueSid: String? = nil,
        taskQueueName: String? = nil,
        friendlyName: String? = nil,
        taskChannel: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceWorkerStatistics {
        try await self.contract.v1.workspaces.workers.statistics.get(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Request.GetWorkspaceSidQuery(
                minutes: minutes,
                startDate: startDate,
                endDate: endDate,
                taskQueueSid: taskQueueSid,
                taskQueueName: taskQueueName,
                friendlyName: friendlyName,
                taskChannel: taskChannel
            )
        ).body
    }

    public func getReply(
        minutes: Int64? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        taskQueueSid: String? = nil,
        taskQueueName: String? = nil,
        friendlyName: String? = nil,
        taskChannel: String? = nil
    ) async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Reply.GetWorkspaceSidQueryHeaders, Twilio.Taskrouter.WorkspaceWorkerStatistics>
    {
        try await self.contract.v1.workspaces.workers.statistics.get(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Request.GetWorkspaceSidQuery(
                minutes: minutes,
                startDate: startDate,
                endDate: endDate,
                taskQueueSid: taskQueueSid,
                taskQueueName: taskQueueName,
                friendlyName: friendlyName,
                taskChannel: taskChannel
            )
        )
    }
}
