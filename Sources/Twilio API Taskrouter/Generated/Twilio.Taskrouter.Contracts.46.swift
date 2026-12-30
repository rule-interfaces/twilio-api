public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace {
    public struct Event: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
        package let sid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace {
    public func event(_ sid: String) -> Twilio.Taskrouter.Path.V1.Workspace.Event { .init(contract: contract, workspaceSid: workspaceSid, sid: sid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Event {
    public func get() async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceEvent {
        try await self.contract.v1.workspaces.events.get(workspaceSid: self.workspaceSid, sid: self.sid).body
    }

    public func getReply() async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Events.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceEvent> {
        try await self.contract.v1.workspaces.events.get(workspaceSid: self.workspaceSid, sid: self.sid)
    }
}
