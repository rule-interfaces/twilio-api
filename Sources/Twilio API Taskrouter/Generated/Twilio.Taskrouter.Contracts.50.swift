public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace {
    public struct TaskChannel: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
        package let sid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace {
    public func taskChannel(_ sid: String) -> Twilio.Taskrouter.Path.V1.Workspace.TaskChannel { .init(contract: contract, workspaceSid: workspaceSid, sid: sid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.TaskChannel {
    public func get() async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceTaskChannel {
        try await self.contract.v1.workspaces.taskChannels.get(workspaceSid: self.workspaceSid, sid: self.sid).body
    }

    public func update(friendlyName: String? = nil, channelOptimizedRouting: Bool? = nil) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceTaskChannel {
        try await self.contract.v1.workspaces.taskChannels.update(
            workspaceSid: self.workspaceSid,
            sid: self.sid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Request.Update(friendlyName: friendlyName, channelOptimizedRouting: channelOptimizedRouting)
        ).body
    }

    public func delete() async throws(Twilio.Taskrouter.Failure) { _ = try await self.contract.v1.workspaces.taskChannels.delete(workspaceSid: self.workspaceSid, sid: self.sid) }

    public func getReply() async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceTaskChannel>
    {
        try await self.contract.v1.workspaces.taskChannels.get(workspaceSid: self.workspaceSid, sid: self.sid)
    }

    public func updateReply(
        friendlyName: String? = nil,
        channelOptimizedRouting: Bool? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Reply.UpdateHeaders, Twilio.Taskrouter.WorkspaceTaskChannel> {
        try await self.contract.v1.workspaces.taskChannels.update(
            workspaceSid: self.workspaceSid,
            sid: self.sid,
            TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Request.Update(friendlyName: friendlyName, channelOptimizedRouting: channelOptimizedRouting)
        )
    }

    public func deleteReply() async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.TaskChannels.Reply.DeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.v1.workspaces.taskChannels.delete(workspaceSid: self.workspaceSid, sid: self.sid)
    }
}
