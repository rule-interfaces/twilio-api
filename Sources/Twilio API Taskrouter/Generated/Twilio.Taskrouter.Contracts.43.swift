public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace {
    public struct RealTimeStatistics: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace {
    public var realTimeStatistics: Twilio.Taskrouter.Path.V1.Workspace.RealTimeStatistics { .init(contract: contract, workspaceSid: workspaceSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.RealTimeStatistics {
    public func get(taskChannel: String? = nil) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceRealTimeStatistics {
        try await self.contract.v1.workspaces.realTimeStatistics.get(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.RealTimeStatistics.Request.GetQuery(taskChannel: taskChannel)
        ).body
    }

    public func getReply(
        taskChannel: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.RealTimeStatistics.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceRealTimeStatistics> {
        try await self.contract.v1.workspaces.realTimeStatistics.get(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.RealTimeStatistics.Request.GetQuery(taskChannel: taskChannel)
        )
    }
}
