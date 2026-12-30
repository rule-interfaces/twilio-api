public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace.Worker {
    public struct Statistics: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
        package let workerSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Worker {
    public var statistics: Twilio.Taskrouter.Path.V1.Workspace.Worker.Statistics { .init(contract: contract, workspaceSid: workspaceSid, workerSid: workerSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Worker.Statistics {
    public func get(
        minutes: Int64? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        taskChannel: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceWorkerInstanceStatistics {
        try await self.contract.v1.workspaces.workers.statistics.get(
            workspaceSid: self.workspaceSid,
            workerSid: self.workerSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Request.GetWorkspaceSidWorkerSidQuery(minutes: minutes, startDate: startDate, endDate: endDate, taskChannel: taskChannel)
        ).body
    }

    public func getReply(
        minutes: Int64? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        taskChannel: String? = nil
    ) async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Reply.GetWorkspaceSidWorkerSidHeaders, Twilio.Taskrouter.WorkspaceWorkerInstanceStatistics>
    {
        try await self.contract.v1.workspaces.workers.statistics.get(
            workspaceSid: self.workspaceSid,
            workerSid: self.workerSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Statistics.Request.GetWorkspaceSidWorkerSidQuery(minutes: minutes, startDate: startDate, endDate: endDate, taskChannel: taskChannel)
        )
    }
}
