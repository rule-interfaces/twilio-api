public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace.Worker {
    public struct Channel: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
        package let workerSid: String
        package let sid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Worker {
    public func channel(_ sid: String) -> Twilio.Taskrouter.Path.V1.Workspace.Worker.Channel { .init(contract: contract, workspaceSid: workspaceSid, workerSid: workerSid, sid: sid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Worker.Channel {
    public func get() async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceWorkerChannel {
        try await self.contract.v1.workspaces.workers.channels.get(workspaceSid: self.workspaceSid, workerSid: self.workerSid, sid: self.sid).body
    }

    public func update(capacity: Int64? = nil, available: Bool? = nil) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceWorkerChannel {
        try await self.contract.v1.workspaces.workers.channels.update(
            workspaceSid: self.workspaceSid,
            workerSid: self.workerSid,
            sid: self.sid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Channels.Request.Update(capacity: capacity, available: available)
        ).body
    }

    public func getReply() async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Channels.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceWorkerChannel>
    {
        try await self.contract.v1.workspaces.workers.channels.get(workspaceSid: self.workspaceSid, workerSid: self.workerSid, sid: self.sid)
    }

    public func updateReply(
        capacity: Int64? = nil,
        available: Bool? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Channels.Reply.UpdateHeaders, Twilio.Taskrouter.WorkspaceWorkerChannel> {
        try await self.contract.v1.workspaces.workers.channels.update(
            workspaceSid: self.workspaceSid,
            workerSid: self.workerSid,
            sid: self.sid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Channels.Request.Update(capacity: capacity, available: available)
        )
    }
}
