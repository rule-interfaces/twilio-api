public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace {
    public struct Worker: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
        package let workerSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace {
    public func worker(_ workerSid: String) -> Twilio.Taskrouter.Path.V1.Workspace.Worker { .init(contract: contract, workspaceSid: workspaceSid, workerSid: workerSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Worker {
    public func get() async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceWorker {
        try await self.contract.v1.workspaces.workers.get(workspaceSid: self.workspaceSid, workerSid: self.workerSid).body
    }

    public func update(
        activitySid: String? = nil,
        attributes: String? = nil,
        friendlyName: String? = nil,
        rejectPendingReservations: Bool? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> Twilio.Taskrouter.WorkspaceWorker {
        try await self.contract.v1.workspaces.workers.update(
            workspaceSid: self.workspaceSid,
            workerSid: self.workerSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.Update(
                activitySid: activitySid,
                attributes: attributes,
                friendlyName: friendlyName,
                rejectPendingReservations: rejectPendingReservations
            )
        ).body
    }

    public func delete(ifMatch: String? = nil) async throws(Twilio.Taskrouter.Failure) {
        _ = try await self.contract.v1.workspaces.workers.delete(
            workspaceSid: self.workspaceSid,
            workerSid: self.workerSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.DeleteHeaders(ifMatch: ifMatch)
        )
    }

    public func getReply() async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.GetHeaders, Twilio.Taskrouter.WorkspaceWorker> {
        try await self.contract.v1.workspaces.workers.get(workspaceSid: self.workspaceSid, workerSid: self.workerSid)
    }

    public func updateReply(
        activitySid: String? = nil,
        attributes: String? = nil,
        friendlyName: String? = nil,
        rejectPendingReservations: Bool? = nil,
        ifMatch: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.UpdateHeaders, Twilio.Taskrouter.WorkspaceWorker> {
        try await self.contract.v1.workspaces.workers.update(
            workspaceSid: self.workspaceSid,
            workerSid: self.workerSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.UpdateHeaders(ifMatch: ifMatch),
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.Update(
                activitySid: activitySid,
                attributes: attributes,
                friendlyName: friendlyName,
                rejectPendingReservations: rejectPendingReservations
            )
        )
    }

    public func deleteReply(
        ifMatch: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Reply.DeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.v1.workspaces.workers.delete(
            workspaceSid: self.workspaceSid,
            workerSid: self.workerSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Request.DeleteHeaders(ifMatch: ifMatch)
        )
    }
}
