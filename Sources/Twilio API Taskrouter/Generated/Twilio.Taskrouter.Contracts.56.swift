public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Taskrouter_Types

extension Twilio.Taskrouter.Path.V1.Workspace.Worker {
    public struct Channels: Sendable {
        package let contract: TwilioTaskrouterContracts.API
        package let workspaceSid: String
        package let workerSid: String
    }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Worker {
    public var channels: Twilio.Taskrouter.Path.V1.Workspace.Worker.Channels { .init(contract: contract, workspaceSid: workspaceSid, workerSid: workerSid) }
}

extension Twilio.Taskrouter.Path.V1.Workspace.Worker.Channels {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure) -> TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Channels.Reply.List {
        try await self.contract.v1.workspaces.workers.channels.list(
            workspaceSid: self.workspaceSid,
            workerSid: self.workerSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Channels.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Taskrouter.Failure)
        -> HTTP.Reply.Message<TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Channels.Reply.ListHeaders, TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Channels.Reply.List>
    {
        try await self.contract.v1.workspaces.workers.channels.list(
            workspaceSid: self.workspaceSid,
            workerSid: self.workerSid,
            TwilioTaskrouterContracts.API.V1.Workspaces.Workers.Channels.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
