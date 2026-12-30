public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace {
    public struct Activity: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
        package let sid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace {
    public func activity(_ sid: String) -> Twilio.Taskrouter.Path.V1.Workspace.Activity { .init(contract: contract, workspaceSid: workspaceSid, sid: sid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Activity {
    public func get() async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceActivity {
        try await self.contract.v1.workspaces.activities.get(workspaceSid: self.workspaceSid, sid: self.sid).body
    }

    public func update(friendlyName: String? = nil) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceActivity {
        try await self.contract.v1.workspaces.activities.update(
            workspaceSid: self.workspaceSid,
            sid: self.sid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Request.Update(friendlyName: friendlyName)
        ).body
    }

    public func delete() async throws(Twilio.Taskrouter.Failure) { _ = try await self.contract.v1.workspaces.activities.delete(workspaceSid: self.workspaceSid, sid: self.sid) }

    public func getReply() async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceActivity> {
        try await self.contract.v1.workspaces.activities.get(workspaceSid: self.workspaceSid, sid: self.sid)
    }

    public func updateReply(
        friendlyName: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Reply.UpdateHeaders, Twilio.Taskrouter.WorkspaceActivity> {
        try await self.contract.v1.workspaces.activities.update(
            workspaceSid: self.workspaceSid,
            sid: self.sid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Request.Update(friendlyName: friendlyName)
        )
    }

    public func deleteReply() async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Activities.Reply.DeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.v1.workspaces.activities.delete(workspaceSid: self.workspaceSid, sid: self.sid)
    }
}
