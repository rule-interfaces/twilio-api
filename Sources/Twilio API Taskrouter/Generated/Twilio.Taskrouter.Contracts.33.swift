public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace {
    public struct TaskChannels: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace {
    public var taskChannels: Twilio.Taskrouter.Path.V1.Workspace.TaskChannels { .init(contract: contract, workspaceSid: workspaceSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.TaskChannels {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Reply.List {
        try await self.contract.v1.workspaces.taskChannels.list(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        ).body
    }

    public func create(friendlyName: String, uniqueName: String, channelOptimizedRouting: Bool? = nil) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceTaskChannel {
        try await self.contract.v1.workspaces.taskChannels.create(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Request.Create(friendlyName: friendlyName, uniqueName: uniqueName, channelOptimizedRouting: channelOptimizedRouting)
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Reply.ListHeaders, TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Reply.List>
    {
        try await self.contract.v1.workspaces.taskChannels.list(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func createReply(
        friendlyName: String,
        uniqueName: String,
        channelOptimizedRouting: Bool? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Reply.CreateHeaders, Twilio.Taskrouter.WorkspaceTaskChannel> {
        try await self.contract.v1.workspaces.taskChannels.create(
            workspaceSid: self.workspaceSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Request.Create(friendlyName: friendlyName, uniqueName: uniqueName, channelOptimizedRouting: channelOptimizedRouting)
        )
    }
}
