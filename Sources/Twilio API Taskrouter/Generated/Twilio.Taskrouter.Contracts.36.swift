public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace.TaskQueues {
    public struct Statistics: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace.TaskQueues {
    public var statistics: Twilio.Taskrouter.Path.V1.Workspace.TaskQueues.Statistics { .init(contract: contract, workspaceSid: workspaceSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.TaskQueues.Statistics {
    public func list(
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        friendlyName: String? = nil,
        minutes: Int64? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        taskChannel: String? = nil,
        splitByWaitTime: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Statistics.Reply.List {
        try await self.contract.v1.workspaces.taskQueues.statistics.list(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Statistics.Request.ListQuery(
                endDate: endDate,
                friendlyName: friendlyName,
                minutes: minutes,
                startDate: startDate,
                taskChannel: taskChannel,
                splitByWaitTime: splitByWaitTime,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        ).body
    }

    public func listReply(
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        friendlyName: String? = nil,
        minutes: Int64? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        taskChannel: String? = nil,
        splitByWaitTime: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Statistics.Reply.ListHeaders, TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Statistics.Reply.List>
    {
        try await self.contract.v1.workspaces.taskQueues.statistics.list(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.Statistics.Request.ListQuery(
                endDate: endDate,
                friendlyName: friendlyName,
                minutes: minutes,
                startDate: startDate,
                taskChannel: taskChannel,
                splitByWaitTime: splitByWaitTime,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
