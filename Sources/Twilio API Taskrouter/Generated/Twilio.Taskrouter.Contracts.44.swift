public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace {
    public struct Statistics: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace {
    public var statistics: Twilio.Taskrouter.Path.V1.Workspace.Statistics { .init(contract: contract, workspaceSid: workspaceSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Statistics {
    public func get(
        minutes: Int64? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        taskChannel: String? = nil,
        splitByWaitTime: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceStatistics {
        try await self.contract.v1.workspaces.statistics.get(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Statistics.Request.GetQuery(
                minutes: minutes,
                startDate: startDate,
                endDate: endDate,
                taskChannel: taskChannel,
                splitByWaitTime: splitByWaitTime
            )
        ).body
    }

    public func getReply(
        minutes: Int64? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        taskChannel: String? = nil,
        splitByWaitTime: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Statistics.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceStatistics> {
        try await self.contract.v1.workspaces.statistics.get(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Statistics.Request.GetQuery(
                minutes: minutes,
                startDate: startDate,
                endDate: endDate,
                taskChannel: taskChannel,
                splitByWaitTime: splitByWaitTime
            )
        )
    }
}
