public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace.TaskQueues {
    public struct RealTimeStatistics: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace.TaskQueues {
    public var realTimeStatistics: Twilio.Taskrouter.Path.V1.Workspace.TaskQueues.RealTimeStatistics { .init(contract: contract, workspaceSid: workspaceSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.TaskQueues.RealTimeStatistics {
    public func create(_ request: JSON) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceTaskQueueBulkRealTimeStatistics {
        try await self.contract.v1.workspaces.taskQueues.realTimeStatistics.create(workspaceSid: self.workspaceSid, request).body
    }

    public func createReply(
        _ request: JSON
    ) async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskQueues.RealTimeStatistics.Reply.CreateHeaders, Twilio.Taskrouter.WorkspaceTaskQueueBulkRealTimeStatistics>
    {
        try await self.contract.v1.workspaces.taskQueues.realTimeStatistics.create(workspaceSid: self.workspaceSid, request)
    }
}
